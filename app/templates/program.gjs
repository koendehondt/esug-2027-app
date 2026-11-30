import { pageTitle } from 'ember-page-title';
import { LinkTo } from '@ember/routing';
import ProgramSchedule from '../components/program-schedule';
import program2027Preview from '../data/program-2027-preview';
import currentEdition from '../data/current-edition';
import Component from '@glimmer/component';
import { service } from '@ember/service';
import programIsConfirmed from '../utils/program-is-confirmed';

// The "not published yet" notice disappears once the program is confirmed
// (app/utils/program-is-confirmed.js).
export default class ProgramTemplate extends Component {
  @service clock;

  get isConfirmed() {
    return programIsConfirmed(this.clock.now());
  }

  <template>
    {{pageTitle "Program"}}

    <article class="page">
      <div class="page-hero">
        <img src="/images/tiles/program.jpg" alt="" class="page-hero-image" />
        <LinkTo @route="index" class="page-back" aria-label="Home">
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
      </div>
      <h1>Conference Program</h1>
      {{#unless this.isConfirmed}}
        <div class="page-notice">
          <p>
            The full conference program is not published yet. The schedule of talks, workshops, and events will be added
            here once confirmed.
          </p>
          <p>
            While the
            {{currentEdition.year}}
            lineup is being decided, here's the shape of a typical ESUG day &mdash; talk slots, breaks, lunch, and
            events.
          </p>
        </div>
      {{/unless}}

      <p class="program-preview-intro">
        The full ESUG
        {{currentEdition.year}}
        program &mdash; pick a day to see its sessions.
      </p>
      <ProgramSchedule @days={{program2027Preview}} />
    </article>

    {{outlet}}
  </template>
}
