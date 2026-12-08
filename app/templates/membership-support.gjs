import { pageTitle } from 'ember-page-title';
import PageHero from '../components/page-hero';

<template>
  {{pageTitle "Membership and Support"}}

  <article class="page">
    <PageHero
      @image="/images/tiles/membership-support.jpg"
      @title="Membership and Support"
      @backRoute="index"
      @backLabel="Home"
    />
    <h1>Membership and Support</h1>

    <p>
      By becoming a member of the European Smalltalk User Group, you support ESUG's actions to promote the use of
      Smalltalk in both industry and academia. As a member, you get:
    </p>
    <ul>
      <li>Access to the ESUG mailing list (only members can send emails to the list)</li>
      <li>Access to the mobility program</li>
      <li>Access to the book sponsoring</li>
      <li>Access to the scientific publication sponsoring</li>
      <li>Access to the SummerTalk program</li>
      <li>Access to the free books and other resources</li>
      <li>The right to vote in board elections</li>
    </ul>

    <h2 class="page-section-heading">How to Become a Member?</h2>
    <p>To become a member of ESUG you can:</p>
    <ul>
      <li>Subscribe online to the
        <a
          href="https://lists.esug.org/postorius/lists/"
          class="talk-link"
          target="_blank"
          rel="noopener noreferrer"
        >ESUG mailing list</a></li>
      <li>Attend the ESUG yearly conference</li>
    </ul>

    <h2 class="page-section-heading">How to Support ESUG?</h2>
    <ul>
      <li>Attend the conference!</li>
      <li>Donate to
        <a
          href="https://www.helloasso.com/associations/esug"
          class="talk-link"
          target="_blank"
          rel="noopener noreferrer"
        >ESUG @ HelloAsso.com</a>!</li>
    </ul>
  </article>

  {{outlet}}
</template>
