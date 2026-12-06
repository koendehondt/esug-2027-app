import { pageTitle } from 'ember-page-title';
import { LinkTo } from '@ember/routing';
import PresentationSearch from '../components/presentation-search';

<template>
  {{pageTitle "Presentation Archive"}}

  <article class="page">
    <div class="page-hero">
      <img src="/images/tiles/presentations.jpg" alt="" class="page-hero-image" />
      <LinkTo @route="index" class="page-back" aria-label="Home">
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
    </div>
    <h1>Presentation Archive</h1>
    <p>
      Search ESUG presentations since 1993 by title, speaker, or year. No conferences were held in 2020 and 2021.
    </p>
    <p>
      Check IWST to include its papers up to 2025. Later ones are on the IWST
      <a
        href="https://conf.researchr.org/home/iwst-2026"
        class="talk-link"
        target="_blank"
        rel="noopener noreferrer"
      >website</a>.
    </p>

    <PresentationSearch @presentations={{@model}} />
  </article>

  {{outlet}}
</template>
