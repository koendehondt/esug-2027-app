import { pageTitle } from 'ember-page-title';
import currentEdition from '../data/current-edition';
import PageHero from '../components/page-hero';

<template>
  {{pageTitle "IWST"}}

  <article class="page">
    <PageHero
      @image="/images/tiles/workshop.jpg"
      @title="International Workshop on Smalltalk Technologies"
      @backRoute="index"
      @backLabel="Home"
    />
    <h1>International Workshop on Smalltalk Technologies</h1>

    <p>
      The goal of the workshop is to create a forum around contributions and experiences in building or using
      technologies related to Smalltalk. While maturity of presented ideas and results is not crucial, it is expected
      that their presentation triggers discussion and exchange of ideas. A paper can cover any aspect of Smalltalk,
      theoretical or practical. Authors are invited to submit research articles or industrial papers.
    </p>
    <p>
      Please refer to the
      <a
        href="https://conf.researchr.org/home/iwst-2027"
        class="talk-link"
        target="_blank"
        rel="noopener noreferrer"
      >IWST website</a>
      for information on the workshop.
    </p>

    <h2 class="page-section-heading">Important dates</h2>
    <p>
      <strong>Abstract submission deadline:</strong>
      14 March
      {{currentEdition.year}}
      AoE.
    </p>
    <p>
      <strong>Paper submission deadline:</strong>
      16 May
      {{currentEdition.year}}
      AoE.
    </p>
  </article>

  {{outlet}}
</template>
