import UIKit
import WebKit

// The edge swipes to go back and forward, done by the app instead of by
// WKWebView.
//
// WKWebView has its own swipes (`allowsBackForwardNavigationGestures`),
// which slide in a snapshot of the previous or next page. But WebKit only
// takes those snapshots when it loads a page, not when a page calls
// history.pushState, which is how the Ember app moves between pages. So the
// previous page had no snapshot and the swipe showed an empty page until it
// ended.
//
// Here the web app tells us just before the page on screen changes (the
// "willNavigate" message, see app/utils/native-navigation.js); we then keep
// a snapshot of that page, which is still on screen, for its history entry.
// A swipe from the left edge slides the current page off over the previous
// page's snapshot, like a navigation controller; a swipe from the right
// edge slides the next page's snapshot in over the current page. When the
// swipe completes we go back or forward and keep the snapshot on top until
// the web app has rendered that page ("didNavigate").
final class SwipeNavigationController: NSObject, UIGestureRecognizerDelegate, WKScriptMessageHandler {
    static let messageName = "nativeNavigation"

    private enum Direction {
        case back, forward
    }

    private weak var webView: WKWebView?
    private var backPan: UIScreenEdgePanGestureRecognizer?
    private var forwardPan: UIScreenEdgePanGestureRecognizer?

    // Snapshot of each page the visitor left, by its history entry. The
    // entries are weak keys: a snapshot goes once its entry is no longer in
    // the back/forward list.
    private let snapshots = NSMapTable<WKBackForwardListItem, UIView>.weakToStrongObjects()

    // The history entry of the page on screen, as of the last "didNavigate".
    // When going back or forward from the web page itself (an in-app back
    // arrow), WebKit has already made the destination its current item by
    // the time "willNavigate" arrives, while this one is still on screen.
    private weak var displayedItem: WKBackForwardListItem?

    // During a swipe: the page underneath (which stays put apart from a
    // slight shift), the dimming over it, and the page on top (which slides).
    private var overlay: UIView?
    private var lowerPage: UIView?
    private var dimming: UIView?
    private var upperPage: UIView?
    private var direction = Direction.back
    private var isWaitingForPage = false

    // How far the lower page is shifted to the left when fully covered, as
    // a fraction of the width (as in UINavigationController).
    private let parallax: CGFloat = 0.3

    func install(on webView: WKWebView) {
        self.webView = webView
        webView.allowsBackForwardNavigationGestures = false
        webView.configuration.userContentController.add(WeakMessageHandler(self), name: Self.messageName)

        let backPan = UIScreenEdgePanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        backPan.edges = .left
        let forwardPan = UIScreenEdgePanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        forwardPan.edges = .right
        for pan in [backPan, forwardPan] {
            pan.delegate = self
            webView.addGestureRecognizer(pan)
            // A touch at the edge is a swipe, not a scroll.
            webView.scrollView.panGestureRecognizer.require(toFail: pan)
        }
        self.backPan = backPan
        self.forwardPan = forwardPan
    }

    // MARK: Messages from the web app

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let webView = webView, let event = message.body as? String else { return }

        switch event {
        case "willNavigate":
            // The page being left is still on screen: this message arrives
            // before the web view has drawn the next page. During a swipe
            // the overlay covers it, and the swipe keeps its own snapshot.
            guard overlay == nil,
                  let item = displayedItem ?? webView.backForwardList.currentItem,
                  let snapshot = webView.snapshotView(afterScreenUpdates: false) else { return }
            snapshots.setObject(snapshot, forKey: item)
        case "didNavigate":
            displayedItem = webView.backForwardList.currentItem
            if isWaitingForPage {
                removeOverlay(animated: true)
            }
        default:
            break
        }
    }

    // MARK: Gestures

    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        guard overlay == nil, let webView = webView else { return false }
        if gestureRecognizer === backPan {
            return webView.canGoBack
        }
        if gestureRecognizer === forwardPan {
            return webView.canGoForward
        }
        return false
    }

    @objc private func handlePan(_ gesture: UIScreenEdgePanGestureRecognizer) {
        guard let webView = webView else { return }
        let direction: Direction = gesture === backPan ? .back : .forward
        // Positive towards completing the swipe: rightwards to go back,
        // leftwards to go forward.
        let sign: CGFloat = direction == .back ? 1 : -1
        let width = max(webView.bounds.width, 1)
        let progress = min(max(sign * gesture.translation(in: webView).x / width, 0), 1)

        switch gesture.state {
        case .began:
            beginSwipe(direction, in: webView)
            setProgress(progress)
        case .changed:
            setProgress(progress)
        case .ended:
            let velocity = sign * gesture.velocity(in: webView).x
            let completes = velocity > 300 || (progress > 0.5 && velocity > -300)
            endSwipe(completing: completes, from: progress, velocity: velocity)
        case .cancelled, .failed:
            endSwipe(completing: false, from: progress, velocity: 0)
        default:
            break
        }
    }

    private func beginSwipe(_ direction: Direction, in webView: WKWebView) {
        let bounds = webView.bounds
        let list = webView.backForwardList

        let overlay = UIView(frame: bounds)
        overlay.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        overlay.backgroundColor = webView.backgroundColor
        overlay.clipsToBounds = true

        let current = webView.snapshotView(afterScreenUpdates: false) ?? UIView()
        if let item = list.currentItem {
            snapshots.setObject(current, forKey: item)
        }
        let targetItem = direction == .back ? list.backItem : list.forwardItem
        // Without a snapshot (the app was opened on that page's history
        // entry, for instance), an empty page in the background colour.
        let target = targetItem.flatMap { snapshots.object(forKey: $0) } ?? UIView()
        target.backgroundColor = webView.backgroundColor

        // Going back, the current page slides off the previous one; going
        // forward, the next page slides in over the current one.
        let (lower, upper) = direction == .back ? (target, current) : (current, target)

        lower.transform = .identity
        lower.frame = bounds
        overlay.addSubview(lower)

        let dimming = UIView(frame: bounds)
        dimming.backgroundColor = UIColor.black.withAlphaComponent(0.1)
        overlay.addSubview(dimming)

        upper.transform = .identity
        upper.frame = bounds
        upper.layer.shadowColor = UIColor.black.cgColor
        upper.layer.shadowOpacity = 0.25
        upper.layer.shadowRadius = 8
        upper.layer.shadowOffset = .zero
        upper.layer.shadowPath = UIBezierPath(rect: CGRect(origin: .zero, size: bounds.size)).cgPath
        overlay.addSubview(upper)

        webView.addSubview(overlay)
        self.overlay = overlay
        self.lowerPage = lower
        self.dimming = dimming
        self.upperPage = upper
        self.direction = direction
    }

    // `progress` goes from 0 (nothing happened yet) to 1 (the swipe is
    // complete), in either direction.
    private func setProgress(_ progress: CGFloat) {
        guard let width = overlay?.bounds.width else { return }
        // How far the upper page has slid off to the right: 0 is covering
        // the lower page, 1 is gone.
        let offset = direction == .back ? progress : 1 - progress
        upperPage?.transform = CGAffineTransform(translationX: offset * width, y: 0)
        lowerPage?.transform = CGAffineTransform(translationX: -(1 - offset) * width * parallax, y: 0)
        dimming?.alpha = 1 - offset
    }

    private func endSwipe(completing: Bool, from progress: CGFloat, velocity: CGFloat) {
        guard let width = overlay?.bounds.width else { return }
        let target: CGFloat = completing ? 1 : 0
        let distance = abs(target - progress) * width
        let duration = min(max(TimeInterval(distance / max(abs(velocity), 1)), 0.15), 0.3)
        let direction = self.direction

        UIView.animate(withDuration: duration, delay: 0, options: [.curveEaseOut], animations: {
            self.setProgress(target)
        }, completion: { _ in
            guard completing, let webView = self.webView else {
                self.removeOverlay(animated: false)
                return
            }
            // Keep only the page we're going to on screen.
            if direction == .back {
                self.upperPage?.removeFromSuperview()
            } else {
                self.lowerPage?.removeFromSuperview()
            }
            self.dimming?.removeFromSuperview()
            self.isWaitingForPage = true
            if direction == .back {
                webView.goBack()
            } else {
                webView.goForward()
            }
            // In case "didNavigate" never comes.
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [weak self] in
                guard let self = self, self.isWaitingForPage else { return }
                self.removeOverlay(animated: true)
            }
        })
    }

    private func removeOverlay(animated: Bool) {
        guard let overlay = overlay else { return }
        self.overlay = nil
        lowerPage = nil
        dimming = nil
        upperPage = nil
        isWaitingForPage = false

        // The snapshots stay in `snapshots` for a later swipe.
        let remove = {
            overlay.subviews.forEach { $0.removeFromSuperview() }
            overlay.removeFromSuperview()
        }
        if animated {
            UIView.animate(withDuration: 0.12, animations: { overlay.alpha = 0 }, completion: { _ in remove() })
        } else {
            remove()
        }
    }
}

// WKUserContentController keeps its message handlers strongly; this keeps
// SwipeNavigationController from being kept alive by the web view.
private final class WeakMessageHandler: NSObject, WKScriptMessageHandler {
    weak var target: WKScriptMessageHandler?

    init(_ target: WKScriptMessageHandler) {
        self.target = target
    }

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        target?.userContentController(userContentController, didReceive: message)
    }
}
