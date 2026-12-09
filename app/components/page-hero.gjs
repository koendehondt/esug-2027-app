import Component from '@glimmer/component';
import { LinkTo } from '@ember/routing';
import { modifier } from 'ember-modifier';

// How far (in px) above its place in the bar the <h1> of a tile page starts
// to shrink and move towards it.
const SHRINK_DISTANCE = 150;

// Over this last part of the shrinking, the <h1> fades out and the bar title,
// moving along with it, fades in. They match for a one-line title; a longer
// title wraps differently in the bar, and the fade hides the difference.
const FADE_DISTANCE = 30;

// Where the bar title sits in the viewport, leaving out the transform
// shrinkHeading gives it. The bar is sticky, so it is the title's offsetParent.
function restingTitleRect(bar) {
  const title = bar.querySelector('.page-bar-title');
  const barRect = bar.getBoundingClientRect();
  return { top: barRect.top + title.offsetTop, left: barRect.left + title.offsetLeft };
}

const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');

const clamp01 = (value) => Math.min(Math.max(value, 0), 1);

// On a tile page the <h1> sits below the hero. While it scrolls up towards
// the bar, it shrinks to the bar title's size and moves right, so it ends up
// exactly where the bar title sits, beside the back button, and fades into
// it. Then the bar takes over: it gets its background and the <h1> is hidden.
// Returns whether the bar has taken over.
function shrinkHeading(bar, heading) {
  const title = bar.querySelector('.page-bar-title');
  const titleRect = restingTitleRect(bar);
  const headingTop = heading.getBoundingClientRect().top;

  // The heading's left edge lines up with the back button's.
  const shiftX = titleRect.left - bar.querySelector('.page-back').getBoundingClientRect().left;
  const scale = parseFloat(getComputedStyle(title).fontSize) / parseFloat(getComputedStyle(heading).fontSize);
  const distance = headingTop - titleRect.top;
  const progress = clamp01((SHRINK_DISTANCE - distance) / SHRINK_DISTANCE);
  const fade = clamp01((FADE_DISTANCE - distance) / FADE_DISTANCE);
  const arrived = progress === 1;

  // Scaling from the top-left corner and moving only sideways keeps the
  // heading's top where the page layout puts it, so progress follows the
  // scroll position exactly.
  heading.style.transformOrigin = 'top left';
  heading.style.transform =
    progress === 0 ? '' : `translateX(${progress * shiftX}px) scale(${1 - progress * (1 - scale)})`;
  heading.style.opacity = fade === 0 ? '' : String(1 - fade);
  heading.style.visibility = arrived ? 'hidden' : '';
  title.style.opacity = String(fade);
  title.style.transform = fade > 0 && distance > 0 ? `translateY(${distance}px)` : '';
  return arrived;
}

// A short page could end before its <h1> has scrolled all the way into the
// bar, leaving it half shrunk. Give such a page just enough height for that,
// and for the space the <h1> takes up in the page to scroll under the bar.
function reserveScrollRoom(bar, heading) {
  const page = bar.parentElement;
  const titleTop = restingTitleRect(bar).top;
  const headingRect = heading.getBoundingClientRect();
  // The page layout ignores the heading's scaling, so offsetHeight is its
  // full height in the page.
  const arrivalScroll =
    window.scrollY +
    Math.max(headingRect.top - titleTop, headingRect.top + heading.offsetHeight - bar.getBoundingClientRect().bottom);
  const pageTop = page.getBoundingClientRect().top + window.scrollY;
  const belowPage = parseFloat(getComputedStyle(page.parentElement).paddingBottom) || 0;
  page.style.minHeight = `${Math.ceil(arrivalScroll + window.innerHeight - pageTop - belowPage)}px`;
}

function reset(bar, heading) {
  heading?.style.removeProperty('transform');
  heading?.style.removeProperty('transform-origin');
  heading?.style.removeProperty('opacity');
  heading?.style.removeProperty('visibility');
  bar.querySelector('.page-bar-title').style.removeProperty('opacity');
  bar.querySelector('.page-bar-title').style.removeProperty('transform');
  bar.parentElement?.style.removeProperty('min-height');
}

// Marks the bar as stuck so it shows the page title next to the back button.
// With the <h1> below the hero (tile pages), that happens once the shrinking
// heading has reached the bar title's place (see shrinkHeading), or, with
// reduced motion, once it starts to scroll under the bar. With the <h1> in
// the hero, beside the back button (talk pages, with speaker and date), it
// happens once the whole hero has scrolled under the bar. Without a heading
// the hero is used.
const trackHeading = modifier((bar) => {
  let shrunkHeading = null;

  const update = ({ layout = false } = {}) => {
    const hero = bar.nextElementSibling;
    const heading = bar.parentElement.querySelector('h1');
    const barBottom = bar.getBoundingClientRect().bottom;
    const tilePage = heading && !hero.contains(heading);
    const shrink = tilePage && !reducedMotion.matches;

    if (shrunkHeading && (shrunkHeading !== heading || !shrink)) {
      reset(bar, shrunkHeading);
    }
    shrunkHeading = shrink ? heading : null;

    let stuck;
    if (shrink) {
      if (layout) {
        reserveScrollRoom(bar, heading);
      }
      stuck = shrinkHeading(bar, heading);
    } else if (tilePage) {
      stuck = heading.getBoundingClientRect().top < barBottom;
    } else {
      stuck = hero.getBoundingClientRect().bottom <= barBottom;
    }
    bar.classList.toggle('page-bar-stuck', stuck);
    bar.classList.toggle('page-bar-handoff', Boolean(shrink));
  };
  const onScroll = () => update();
  const onLayout = () => update({ layout: true });

  // The page grows as the tile image loads, which moves the heading down
  // without a scroll event, so watch the page's size as well. Setting the
  // page's minimum height triggers this once more, with the same outcome.
  const resizeObserver = new ResizeObserver(onLayout);
  resizeObserver.observe(bar.parentElement);
  window.addEventListener('scroll', onScroll, { passive: true });
  window.addEventListener('resize', onLayout);
  reducedMotion.addEventListener('change', onLayout);

  return () => {
    resizeObserver.disconnect();
    window.removeEventListener('scroll', onScroll);
    window.removeEventListener('resize', onLayout);
    reducedMotion.removeEventListener('change', onLayout);
    reset(bar, shrunkHeading);
  };
});

// The top of a sub-page: a back button that stays put while scrolling, with
// the hero beside it that scrolls away. The hero shows the tile @image, if
// any, followed by the block's content. Once the page's <h1> has scrolled
// under the back button, @title appears next to it.
export default class PageHero extends Component {
  // LinkTo refuses an undefined @models, so default to no models.
  get backModels() {
    return this.args.backModels ?? [];
  }

  <template>
    <div class="page-bar" {{trackHeading}}>
      <LinkTo @route={{@backRoute}} @models={{this.backModels}} class="page-back" aria-label={{@backLabel}}>
        <span class="page-back-icon">
          <svg
            viewBox="0 0 24 24"
            width="14"
            height="14"
            fill="none"
            stroke="currentColor"
            stroke-width="3"
            stroke-linecap="round"
            stroke-linejoin="round"
          ><path d="M15 6l-6 6 6 6" /></svg>
        </span>
      </LinkTo>
      <span class="page-bar-title" aria-hidden="true">{{@title}}</span>
    </div>
    <div class="page-hero page-hero-below-bar">
      {{#if @image}}
        <img src={{@image}} alt="" class="page-hero-image" />
      {{/if}}
      {{yield}}
    </div>
  </template>
}
