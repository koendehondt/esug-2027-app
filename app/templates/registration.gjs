import { pageTitle } from 'ember-page-title';
import { LinkTo } from '@ember/routing';
import Component from '@glimmer/component';
import { service } from '@ember/service';
import registrationPhase from 'esug-2027-app/utils/registration-phase';

const REGISTRATION_URL = 'https://registration.esug.org/ESUG';

const RegisterButton = <template>
  <a href={{REGISTRATION_URL}} class="registration-button" target="_blank" rel="noopener noreferrer">Register now</a>
</template>;

// Shown before early registration opens: no link to follow yet.
const DisabledRegisterButton = <template>
  <a class="registration-button" role="link" aria-disabled="true">Register now</a>
</template>;

// The page changes with the registration phase (app/utils/registration-phase.js):
//
// - not open yet: "Registration is not open yet." notice, disabled button in
//   the Early registration box
// - early:        no notice, button in the Early registration box
// - late:         no notice, button in the Late registration box
// - closed:       "Registration is closed." notice, no button
export default class RegistrationTemplate extends Component {
  @service clock;

  get phase() {
    return registrationPhase(this.clock.now());
  }

  get notice() {
    switch (this.phase) {
      case 'not-open':
        return 'Registration is not open yet.';
      case 'closed':
        return 'Registration is closed.';
      default:
        return null;
    }
  }

  get isNotOpen() {
    return this.phase === 'not-open';
  }

  get isEarly() {
    return this.phase === 'early';
  }

  get isLate() {
    return this.phase === 'late';
  }

  get earlyTierIsActive() {
    return this.isNotOpen || this.isEarly;
  }

  <template>
    {{pageTitle "Registration"}}

    <article class="page">
      <div class="page-hero">
        <img src="/images/tiles/registration.jpg" alt="" class="page-hero-image" />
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
      <h1>Conference Registration</h1>
      {{#if this.notice}}
        <p class="page-notice">{{this.notice}}</p>
      {{/if}}

      <div class="registration-tiers">
        <section class="registration-tier {{unless this.earlyTierIsActive 'registration-tier-inactive'}}">
          <h2 class="registration-tier-title">Early registration</h2>
          <p class="registration-tier-price">650,00&nbsp;&euro;</p>
          <p class="registration-tier-detail">for the full conference</p>
          <p class="registration-tier-price">200,00&nbsp;&euro;</p>
          <p class="registration-tier-detail">per day</p>
          <p class="registration-tier-deadline">Deadline: 1 April 2027</p>
          {{#if this.isNotOpen}}
            <DisabledRegisterButton />
          {{else if this.isEarly}}
            <RegisterButton />
          {{/if}}
        </section>
        <section class="registration-tier {{unless this.isLate 'registration-tier-inactive'}}">
          <h2 class="registration-tier-title">Late registration</h2>
          <p class="registration-tier-price">1000,00&nbsp;&euro;</p>
          <p class="registration-tier-detail">for the full conference</p>
          <p class="registration-tier-price">300,00&nbsp;&euro;</p>
          <p class="registration-tier-detail">per day</p>
          {{#if this.isLate}}
            <RegisterButton />
          {{/if}}
        </section>
      </div>

      <ul class="registration-extras">
        <li>Extra person to social event: 80,00&nbsp;&euro;.</li>
        <li>Payment by bank transfer: free of charge.</li>
        <li>You can also pay without extra fees at
          <a
            href="https://www.helloasso.com/associations/esug/evenements/esug-2027"
            class="talk-link"
            target="_blank"
            rel="noopener noreferrer"
          >HelloAsso</a>.</li>
        <li>Payment by credit card: +6% fees.</li>
      </ul>

      <p>
        <strong>Note!</strong>
        In case of very late registrations, we cannot guarantee goodie availability or Social Event entry for extra
        participants.
      </p>
      <p>
        <strong>Cancellation policy</strong>: If you request a refund during the early bird period, we will refund the
        full fee (without charges). If you request a refund after the early bird period ends, we will refund 50%.
      </p>
    </article>

    {{outlet}}
  </template>
}
