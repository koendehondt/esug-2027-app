import { pageTitle } from 'ember-page-title';
import Component from '@glimmer/component';
import { service } from '@ember/service';
import callForPresentationsPhase from 'esug-2027-app/utils/call-for-presentations-phase';
import PageHero from '../components/page-hero';

// The yellow box shows the submission deadline until it has passed, and
// "Submission is closed." from the day after
// (app/utils/call-for-presentations-phase.js).
export default class CallForPresentationsTemplate extends Component {
  @service clock;

  get isClosed() {
    return callForPresentationsPhase(this.clock.now()) === 'closed';
  }

  <template>
    {{pageTitle "Call for Presentations"}}

    <article class="page">
      <PageHero
        @image="/images/tiles/call-for-presentations.jpg"
        @title="Call for Presentations"
        @backRoute="index"
        @backLabel="Home"
      />
      <h1>Call for Presentations</h1>

      <p>
        The ESUG organisation announces the 32nd ESUG conference, to be held at the Vrije Universiteit Brussel (VUB) in
        Brussels, Belgium, from 6 to 9 July 2027.
      </p>

      {{#if this.isClosed}}
        <p class="page-notice">Submission is closed.</p>
      {{else}}
        <div class="page-notice">
          <p>
            <strong>Deadline:</strong>
            1 May 2027.
          </p>
          <p>Places are limited, so do not wait until the last minute to apply.</p>
        </div>
      {{/if}}

      <h2 class="page-section-heading">Presentation format</h2>
      <p>
        Speakers may submit either 30-minute presentations or 45-60 minute hands-on tutorials.
      </p>

      <h2 class="page-section-heading">Topics</h2>
      <p>The conference welcomes submissions covering:</p>
      <ul>
        <li>Microservices, containers, cloud computing, and big data</li>
        <li>XP practices, development tools, and experience reports</li>
        <li>Model-driven and web development, team management</li>
        <li>Meta-modeling, security, new libraries and frameworks</li>
        <li>Educational content, embedded systems, robotics</li>
        <li>SOA, web services, cross-language programming integration</li>
        <li>Teaching insights and business showcases</li>
      </ul>

      <h2 class="page-section-heading">Submission guidelines</h2>
      <p>
        <strong>How to submit:</strong>
        submit a pull request to the
        <a
          href="https://github.com/ESUG/esug.github.io/tree/source/2027-Conference/talks"
          class="talk-link"
          target="_blank"
          rel="noopener noreferrer"
        >ESUG GitHub repository</a>.
      </p>
      <p>
        <strong>Alternatively,</strong>
        email your submission to
        <a href="mailto:omar.abedelkader@inria.fr" class="talk-link">omar.abedelkader@inria.fr</a>
        and
        <a href="mailto:stephane.ducasse@inria.fr" class="talk-link">stephane.ducasse@inria.fr</a>
        with "[ESUG2027]" in the subject line.
      </p>
      <p>Please use the following template for your submission because the email will be processed automatically.</p>
      {{! prettier-ignore }}
      <pre><code>Title:
Name:
Email:
Abstract:
Bio:</code></pre>
      <p>
        Any presentation not respecting this form will be discarded automatically.
      </p>
    </article>

    {{outlet}}
  </template>
}
