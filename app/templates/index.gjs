import { pageTitle } from 'ember-page-title';
import { concat } from '@ember/helper';
import HomeTile from 'esug-2027-app/components/home-tile';
import Component from '@glimmer/component';
import { service } from '@ember/service';
import tiles, { appTiles, archiveTiles, esugTiles, generalArchiveTiles } from 'esug-2027-app/data/home-tiles';
import currentEdition from 'esug-2027-app/data/current-edition';
import headerTitle from 'esug-2027-app/utils/header-title';

export default class IndexTemplate extends Component {
  @service chapters;
  @service clock;

  get headerTitle() {
    return headerTitle(this.clock.now());
  }

  <template>
    {{pageTitle (concat "ESUG " currentEdition.year)}}

    <header class="site-header">
      <span class="site-header-tagline-main">{{this.headerTitle}}</span>
      <img
        src="/images/esug-{{currentEdition.year}}-logo.png"
        alt="ESUG {{currentEdition.year}} - European Smalltalk User Group,
        {{currentEdition.city}}, {{currentEdition.country}}"
        class="site-logo"
      />
      <p class="site-header-tagline">
        <span class="site-header-tagline-sub">{{currentEdition.city}},
          {{currentEdition.dates}}</span>
      </p>
    </header>

    <section class="tile-grid" aria-label="Conference sections">
      {{#each tiles as |tile|}}
        <HomeTile @tile={{tile}} />
      {{/each}}
    </section>

    {{! On mobile devices the other sections are chapters of their own, shown
    by the chapter route (app/data/chapters.js) through the bottom tab bar. }}
    {{#unless this.chapters.useChapters}}
      <h2 class="home-section-heading">ESUG</h2>
      <section class="tile-grid" aria-label="ESUG">
        {{#each esugTiles as |tile|}}
          <HomeTile @tile={{tile}} />
        {{/each}}
      </section>

      <h2 class="home-section-heading">Smalltalk Resources</h2>
      <section class="tile-grid" aria-label="Smalltalk Resources">
        {{#each generalArchiveTiles as |tile|}}
          <HomeTile @tile={{tile}} />
        {{/each}}
      </section>

      <h2 class="home-section-heading">Conference Archives</h2>
      <section class="tile-grid" aria-label="Conference Archives">
        {{#each archiveTiles as |tile|}}
          <HomeTile @tile={{tile}} />
        {{/each}}
      </section>

      <h2 class="home-section-heading">About this App</h2>
      <section class="tile-grid" aria-label="About this App">
        {{#each appTiles as |tile|}}
          <HomeTile @tile={{tile}} />
        {{/each}}
      </section>
    {{/unless}}
  </template>
}
