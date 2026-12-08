import Component from '@glimmer/component';
import { LinkTo } from '@ember/routing';
import { modifier } from 'ember-modifier';

// Marks the bar as stuck so it shows the page title next to the back button.
// With the <h1> below the hero (tile pages), that happens once the heading
// starts to scroll under the bar. With the <h1> in the hero, beside the back
// button (talk pages, with speaker and date), it happens once the whole hero
// has scrolled under the bar. Without a heading the hero is used.
const trackHeading = modifier((bar) => {
  const update = () => {
    const hero = bar.nextElementSibling;
    const heading = bar.parentElement.querySelector('h1');
    const barBottom = bar.getBoundingClientRect().bottom;
    const stuck =
      heading && !hero.contains(heading)
        ? heading.getBoundingClientRect().top < barBottom
        : hero.getBoundingClientRect().bottom <= barBottom;
    bar.classList.toggle('page-bar-stuck', stuck);
  };

  // The page grows as the tile image loads, which moves the heading down
  // without a scroll event, so watch the page's size as well.
  const resizeObserver = new ResizeObserver(update);
  resizeObserver.observe(bar.parentElement);
  window.addEventListener('scroll', update, { passive: true });

  return () => {
    resizeObserver.disconnect();
    window.removeEventListener('scroll', update);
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
