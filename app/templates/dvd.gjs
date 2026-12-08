import { pageTitle } from 'ember-page-title';
import PageHero from '../components/page-hero';

<template>
  {{pageTitle "Smalltalk DVD"}}

  <article class="page">
    <PageHero @image="/images/tiles/dvd.jpg" @title="Smalltalk DVD" @backRoute="past-actions" @backLabel="Back" />
    <h1>Smalltalk DVD</h1>

    <p>
      In August 2008, ESUG assembled a DVD-ROM with Smalltalk systems, books and tutorials: over 4&nbsp;GB of Smalltalk!
    </p>

    <h2 class="page-section-heading">Smalltalk Systems</h2>
    <p>
      The DVD contains the following Smalltalk systems, as trial, full or non-commercial versions:
    </p>
    <ul>
      <li>VisualWorks NC</li>
      <li>VisualAge Smalltalk</li>
      <li>Dolphin Smalltalk</li>
      <li>Smalltalk/X</li>
      <li>GNU Smalltalk</li>
      <li>F-Script</li>
      <li>Squeak 3.9 and 3.10, Pharo, Croquet and Sophie</li>
      <li>Scratch and BotsInc</li>
      <li>Demos of Plopp3D and Buccaneer</li>
      <li>Ambrai Smalltalk</li>
      <li>GemStone</li>
      <li>Strongtalk (with VM source code)</li>
      <li>Self</li>
    </ul>

    <h2 class="page-section-heading">Books and More</h2>
    <p>
      The DVD also includes free out-of-print books, tutorials, lectures, columns and articles about Smalltalk, and
      more.
    </p>
  </article>

  {{outlet}}
</template>
