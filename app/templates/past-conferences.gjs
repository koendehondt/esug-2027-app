import { pageTitle } from 'ember-page-title';
import { LinkTo } from '@ember/routing';
import { archiveYears } from '../data/archive';
import PageHero from '../components/page-hero';

// Every past ESUG conference has an archive in this app, newest first. A
// conference with a logo is shown as a logo tile; the others as a year tile.
const conferenceTiles = [...archiveYears].sort((a, b) => b.year - a.year);

const YearTileContent = <template>
  <span class="conference-tile-frame">
    <span class="conference-year-tile-year">{{@entry.year}}</span>
    <span class="conference-year-tile-location">{{@entry.city}}</span>
    <span class="conference-year-tile-location">{{@entry.country}}</span>
  </span>
</template>;

const LogoTileContent = <template>
  <span class="conference-tile-frame">
    <img
      src={{@entry.logoImage}}
      alt="ESUG {{@entry.year}}, {{@entry.city}}, {{@entry.country}}"
      class="conference-logo-image"
    />
  </span>
</template>;

<template>
  {{pageTitle "Past Conferences"}}

  <article class="page">
    <PageHero
      @image="/images/tiles/past-conferences.jpg"
      @title="Past Conferences"
      @backRoute="index"
      @backLabel="Home"
    />
    <h1>Past Conferences</h1>

    <p>
      Since 1993, the International Smalltalk Conference is organised by ESUG every year, with tutorials, workshops and
      demonstrations on various subjects. There were no ESUG conferences in 2020 and 2021 due to the COVID-19 pandemic.
    </p>

    <p>
      The slides of the presentations at past ESUG conferences are available in the
      <a href="https://archive.esug.org" class="talk-link" target="_blank" rel="noopener noreferrer">ESUG Archive</a>.
      Tap a conference below to see its program, talks, slides and videos. There were no ESUG conferences in 2020 and
      2021 due to the COVID-19 pandemic.
    </p>

    <div class="conference-logo-grid">
      {{#each conferenceTiles as |entry|}}
        {{#if entry.logoImage}}
          <LinkTo @route="archive" @model={{entry.year}} class="conference-logo-tile">
            <LogoTileContent @entry={{entry}} />
          </LinkTo>
        {{else}}
          <LinkTo @route="archive" @model={{entry.year}} class="conference-year-tile">
            <YearTileContent @entry={{entry}} />
          </LinkTo>
        {{/if}}
      {{/each}}
    </div>
  </article>
</template>
