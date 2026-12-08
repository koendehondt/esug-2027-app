import { pageTitle } from 'ember-page-title';
import committeeChairs from 'esug-2027-app/data/organising-committee';
import PageHero from '../components/page-hero';

<template>
  {{pageTitle "Organising Committee"}}

  <article class="page">
    <PageHero
      @image="/images/tiles/organising-committee.jpg"
      @title="Organising Committee"
      @backRoute="index"
      @backLabel="Home"
    />
    <h1>Organising Committee</h1>

    <div class="committee-chairs">
      {{#each committeeChairs as |chair|}}
        <section class="committee-chair">
          <h2 class="committee-chair-title">{{chair.title}}</h2>
          <ul class="committee-chair-names">
            {{#each chair.names as |person|}}
              <li>
                <span class="committee-chair-name">{{person.name}}</span>
                {{#if person.organisation}}
                  <span class="committee-chair-affiliation">{{person.organisation}}</span>
                {{/if}}
                {{#if person.country}}
                  <span class="committee-chair-affiliation">{{person.country}}</span>
                {{/if}}
              </li>
            {{/each}}
          </ul>
        </section>
      {{/each}}
    </div>
  </article>

  {{outlet}}
</template>
