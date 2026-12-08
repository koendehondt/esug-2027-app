import { pageTitle } from 'ember-page-title';
import PageHero from '../components/page-hero';

<template>
  {{pageTitle "Support Your Project"}}

  <article class="page">
    <PageHero
      @image="/images/tiles/project-support.jpg"
      @title="Support Your Project"
      @backRoute="promotion"
      @backLabel="Back"
    />
    <h1>Support Your Project</h1>

    <p>
      ESUG used to support projects related to software development, teaching, lectures, conference presence and so on.
      This programme has ended.
    </p>

    <h2 class="page-section-heading">Past Supported Projects</h2>
    <ul>
      <li>Morphic 3 – Juan Vuletich</li>
      <li>DrGeo Scripting Syntax Extension – Hilaire Fernandes</li>
    </ul>
  </article>

  {{outlet}}
</template>
