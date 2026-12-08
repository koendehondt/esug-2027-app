import { pageTitle } from 'ember-page-title';
import PresentationSearch from '../components/presentation-search';
import PageHero from '../components/page-hero';

<template>
  {{pageTitle "Presentation Archive"}}

  <article class="page">
    <PageHero
      @image="/images/tiles/presentations.jpg"
      @title="Presentation Archive"
      @backRoute="index"
      @backLabel="Home"
    />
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
