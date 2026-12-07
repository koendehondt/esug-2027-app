import Component from '@glimmer/component';
import { service } from '@ember/service';
import { pageTitle } from 'ember-page-title';
import { LinkTo } from '@ember/routing';
import { Capacitor } from '@capacitor/core';

const RichParagraph = <template>
  <p>
    {{#each @runs as |run|}}
      {{#if run.url}}
        <a href={{run.url}} class="talk-link" target="_blank" rel="noopener noreferrer">{{run.text}}</a>
      {{else}}
        {{run.text}}
      {{/if}}
    {{/each}}
  </p>
</template>;

// Most archived slides are PDFs, but some early decks are PowerPoint files
// or zip archives, so only a .pdf link is called "PDF slides".
const isPdf = (url) => /\.pdf$/i.test(url ?? '');

// The note shown at the bottom of the talk page, since this same template
// serves the current edition's Conference Program preview as well as the
// Presentation Archive search and each archived conference's own program.
const DEFAULT_SOURCE_NOTE =
  'From the ESUG 2026 program, reproduced here as a preview of what a typical ESUG talk looks like.';

export default class TalkTemplate extends Component {
  @service programScheduleState;

  // The program page the back link returns to: the one the visitor came
  // from or, for a talk page opened directly by its URL, its year's archive.
  get backRoute() {
    const { lastProgramRoute } = this.programScheduleState;
    if (lastProgramRoute) {
      return lastProgramRoute;
    }
    return this.args.model.year ? 'archive' : 'program';
  }

  get backModels() {
    if (this.programScheduleState.lastProgramRoute) {
      return this.programScheduleState.lastProgramModels;
    }
    return this.args.model.year ? [this.args.model.year] : [];
  }

  get sourceNote() {
    const { lastProgramRoute } = this.programScheduleState;

    if (this.backRoute === 'archive') {
      const program = this.args.model.isIwst ? 'IWST' : 'ESUG';
      return `From the ${program} ${this.backModels[0]} program.`;
    }
    if (lastProgramRoute === 'presentations') {
      return 'Found via the Presentation Archive search.';
    }
    return DEFAULT_SOURCE_NOTE;
  }

  // The native iOS/Android app wraps a WKWebView/WebView that YouTube's
  // embedded player doesn't reliably work inside of (embed requests get
  // rejected, "Error 153"), so the native app links out to YouTube instead
  // of embedding inline. The web build embeds normally, since that works
  // fine in a real browser.
  get isNativePlatform() {
    return Capacitor.isNativePlatform();
  }

  get videoThumbnailUrl() {
    return `https://img.youtube.com/vi/${this.args.model.videoId}/hqdefault.jpg`;
  }

  get videoWatchUrl() {
    return `https://www.youtube.com/watch?v=${this.args.model.videoId}`;
  }

  // A talk can have a PDF of its slides (presentationUrl, on
  // archive.esug.org) and/or the same slides on SlideShare (slideshareUrl,
  // a view-only deck page on the ESUG account). The Presentation section
  // shows whichever exist.
  get hasPresentation() {
    return Boolean(this.args.model.presentationUrl || this.args.model.slideshareUrl);
  }

  <template>
    {{pageTitle (if @model.title @model.title "Talk")}}

    <article class="page">
      <div class="page-hero">
        <LinkTo @route={{this.backRoute}} @models={{this.backModels}} class="page-back" aria-label="Back to program">
          <span class="page-back-icon">
            <svg
              viewBox="0 0 24 24"
              width="14"
              height="14"
              fill="none"
              stroke="currentColor"
              stroke-width="3"
              stroke-linecap="round"
              stroke-linejoin="round"
            ><path d="M15 6l-6 6 6 6" /></svg>
          </span>
        </LinkTo>

        {{#if @model.title}}
          <div class="page-hero-text">
            <h1>{{@model.title}}</h1>
            {{#if @model.presenter}}
              <p class="talk-presenter">{{@model.presenter}}</p>
            {{/if}}
            {{#if @model.year}}
              <span class="presentation-result-meta">
                <span class="presentation-result-year">{{if @model.isIwst "IWST" "ESUG"}}
                  {{@model.year}}</span>
                &middot;
                <span class="presentation-result-datetime">
                  {{@model.date}}
                  &middot;
                  {{@model.time}}
                </span>
              </span>
            {{/if}}
          </div>
        {{/if}}
      </div>

      {{#if @model.title}}
        {{#if @model.abstractParagraphs.length}}
          <h2 class="talk-section-heading talk-abstract-heading">Abstract</h2>
          <p class="talk-abstract-note">
            <em>Submitted in response to the call for participation.</em>
          </p>
          {{#each @model.abstractParagraphs as |runs|}}
            <RichParagraph @runs={{runs}} />
          {{/each}}
        {{/if}}

        {{#if @model.bioParagraphs.length}}
          <h2 class="talk-section-heading">{{if
              @model.hasMultiplePresenters
              "About the speakers"
              "About the speaker"
            }}</h2>
          {{#each @model.bioParagraphs as |runs|}}
            <RichParagraph @runs={{runs}} />
          {{/each}}
        {{/if}}

        {{! An IWST paper links its published paper (paperUrl): a PDF on
          archive.esug.org, or its page in the proceedings (a DOI). }}
        {{#if @model.paperUrl}}
          <h2 class="talk-section-heading">Paper</h2>
          <p>
            <a href={{@model.paperUrl}} class="talk-link" target="_blank" rel="noopener noreferrer">{{if
                (isPdf @model.paperUrl)
                "Download the paper (PDF)"
                "Read the paper in the proceedings"
              }}</a>
          </p>
        {{/if}}

        {{#if this.hasPresentation}}
          <h2 class="talk-section-heading">Presentation</h2>
          {{#if @model.presentationUrl}}
            <p>
              <a href={{@model.presentationUrl}} class="talk-link" target="_blank" rel="noopener noreferrer">Download
                the
                {{if (isPdf @model.presentationUrl) "PDF slides" "slides"}}</a>
            </p>
          {{/if}}
          {{#if @model.slideshareUrl}}
            <p>
              <a href={{@model.slideshareUrl}} class="talk-link" target="_blank" rel="noopener noreferrer">Slides on
                SlideShare</a>
            </p>
          {{/if}}
        {{/if}}

        {{! A tutorial can come with a separate PDF of its exercises
          (exercisesUrl, on archive.esug.org). }}
        {{#if @model.exercisesUrl}}
          <h2 class="talk-section-heading">Exercises</h2>
          <p>
            <a href={{@model.exercisesUrl}} class="talk-link" target="_blank" rel="noopener noreferrer">Download the
              {{if (isPdf @model.exercisesUrl) "PDF exercises" "exercises"}}</a>
          </p>
        {{/if}}

        {{#if @model.videoId}}
          <h2 class="talk-section-heading">Video</h2>
          {{#if this.isNativePlatform}}
            {{! The app's native WebView can't reliably play a YouTube embed
              (see the class comment on isNativePlatform above), so link out
              to YouTube instead of embedding inline. }}
            <a
              href={{this.videoWatchUrl}}
              class="talk-video-wrapper talk-video-link"
              target="_blank"
              rel="noopener noreferrer"
              aria-label="Watch the video on YouTube"
            >
              <img src={{this.videoThumbnailUrl}} alt="" class="talk-video-thumbnail" />
              <span class="talk-video-play-icon">
                <svg viewBox="0 0 68 48" width="68" height="48">
                  <path
                    d="M66.5 7.7c-.8-2.9-2.5-5.1-5.4-5.9C55.8.2 34 .2 34 .2s-21.8 0-27.1 1.6c-2.9.8-4.6 3-5.4 5.9C.2 12.9.2 24 .2 24s0 11.1 1.3 16.3c.8 2.9 2.5 5.1 5.4 5.9C12.2 47.8 34 47.8 34 47.8s21.8 0 27.1-1.6c2.9-.8 4.6-3 5.4-5.9C67.8 35.1 67.8 24 67.8 24s0-11.1-1.3-16.3z"
                    fill="rgba(0,0,0,0.6)"
                  /><path d="M27 34l18-10-18-10z" fill="#fff" />
                </svg>
              </span>
            </a>
          {{else}}
            <div class="talk-video-wrapper">
              <iframe
                src="https://www.youtube-nocookie.com/embed/{{@model.videoId}}"
                title="{{@model.title}} - video recording"
                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                allowfullscreen
              ></iframe>
            </div>
          {{/if}}
        {{/if}}

        <p class="talk-source-note">{{this.sourceNote}}</p>
      {{else}}
        <p class="page-notice">
          We couldn't find that talk. It may have moved &mdash;
          <LinkTo @route={{this.backRoute}} @models={{this.backModels}}>head back to the program</LinkTo>.
        </p>
      {{/if}}
    </article>

    {{outlet}}
  </template>
}
