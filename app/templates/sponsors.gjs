import { pageTitle } from 'ember-page-title';
import { platinumSponsors, goldSponsors, silverSponsors } from 'esug-2027-app/data/sponsors';
import PageHero from '../components/page-hero';

<template>
  {{pageTitle "Sponsors"}}

  <article class="page">
    <PageHero @image="/images/tiles/sponsors.jpg" @title="Sponsors" @backRoute="index" @backLabel="Home" />
    <h1>Sponsors</h1>

    <h2 class="page-section-heading">Platinum Sponsors</h2>
    {{#if platinumSponsors.length}}
      <div class="sponsor-logo-grid">
        {{#each platinumSponsors as |sponsor|}}
          <a href={{sponsor.url}} class="sponsor-logo-link" target="_blank" rel="noopener noreferrer">
            <img src={{sponsor.logo}} alt={{sponsor.name}} class="sponsor-logo sponsor-logo-platinum" />
          </a>
        {{/each}}
      </div>
    {{else}}
      <p class="page-notice">Platinum sponsors will be announced here.</p>
    {{/if}}

    <h2 class="page-section-heading">Golden Sponsors</h2>
    {{#if goldSponsors.length}}
      <div class="sponsor-logo-grid">
        {{#each goldSponsors as |sponsor|}}
          <a href={{sponsor.url}} class="sponsor-logo-link" target="_blank" rel="noopener noreferrer">
            <img src={{sponsor.logo}} alt={{sponsor.name}} class="sponsor-logo sponsor-logo-gold" />
          </a>
        {{/each}}
      </div>
    {{else}}
      <p class="page-notice">Golden sponsors will be announced here.</p>
    {{/if}}

    <h2 class="page-section-heading">Silver Sponsors</h2>
    {{#if silverSponsors.length}}
      <div class="sponsor-logo-grid">
        {{#each silverSponsors as |sponsor|}}
          <a href={{sponsor.url}} class="sponsor-logo-link" target="_blank" rel="noopener noreferrer">
            <img src={{sponsor.logo}} alt={{sponsor.name}} class="sponsor-logo sponsor-logo-silver" />
          </a>
        {{/each}}
      </div>
    {{else}}
      <p class="page-notice">Silver sponsors will be announced here.</p>
    {{/if}}
  </article>

  {{outlet}}
</template>
