import { pageTitle } from 'ember-page-title';
import PageHero from '../components/page-hero';

<template>
  {{pageTitle "Smalltalk"}}

  <article class="page">
    <PageHero @image="/images/tiles/smalltalk.jpg" @title="Smalltalk" @backRoute="index" @backLabel="Home" />
    <h1>Smalltalk</h1>

    <p>
      ESUG collects "Everything Smalltalk" in the
      <a href="https://archive.esug.org" class="talk-link" target="_blank" rel="noopener noreferrer">ESUG Archive</a>.
    </p>

    <h2 class="page-section-heading">Great Old Documents</h2>
    <p>
      The ESUG Archive also holds historical documents about Smalltalk, including PDFs of
      <a
        href="https://archive.esug.org/HistoricalDocuments/TheSmalltalkReport/"
        class="talk-link"
        target="_blank"
        rel="noopener noreferrer"
      ><em>The Smalltalk Report</em></a>.
    </p>

    <h2 class="page-section-heading">Smalltalk Book Anthology</h2>
    <p>
      ESUG has been collecting old Smalltalk books into an
      <a
        href="https://hal.science/SMALLTALK_ANTHOLOGY"
        class="talk-link"
        target="_blank"
        rel="noopener noreferrer"
      >anthology</a>. If you notice a missing book and have it in PDF or another format, please contact
      <a href="mailto:esug-info@esug.org" class="talk-link">esug-info@esug.org</a>.
    </p>
  </article>

  {{outlet}}
</template>
