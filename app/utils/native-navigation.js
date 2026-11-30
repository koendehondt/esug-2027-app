// Tells the iOS app about page changes, for its swipes to go back and
// forward (see ios/App/App/SwipeNavigationController.swift):
//
// - "willNavigate": the visitor is about to leave the page on screen, so the
//   app keeps a snapshot of it to show while swiping back or forward;
// - "didNavigate": a page has been rendered (and scrolled into place).
//
// Does nothing outside the iOS app.
export function notifyNative(event) {
  window.webkit?.messageHandlers?.nativeNavigation?.postMessage(event);
}
