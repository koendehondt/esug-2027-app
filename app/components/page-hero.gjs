import { LinkTo } from '@ember/routing';
import { modifier } from 'ember-modifier';

// Marks the bar as stuck once the page's own <h1> (the heading right after
// the hero) has scrolled up under it, so the bar then shows the page title
// next to the back button. Without such a heading the hero image is used.
const trackHeading = modifier((bar) => {
  const update = () => {
    const page = bar.parentElement;
    const heading = page.querySelector(':scope > h1') ?? bar.nextElementSibling;
    const stuck = heading.getBoundingClientRect().bottom <= bar.getBoundingClientRect().bottom;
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
// the tile image beside it that scrolls away. Once the page's <h1> has
// scrolled under the back button, @title appears next to it.
<template>
  <div class="page-bar" {{trackHeading}}>
    <LinkTo @route={{@backRoute}} class="page-back" aria-label={{@backLabel}}>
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
    <img src={{@image}} alt="" class="page-hero-image" />
  </div>
</template>
