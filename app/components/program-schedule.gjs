import Component from '@glimmer/component';
import { action } from '@ember/object';
import { service } from '@ember/service';
import { tracked } from '@glimmer/tracking';
import { fn } from '@ember/helper';
import { on } from '@ember/modifier';
import { LinkTo } from '@ember/routing';

export default class ProgramSchedule extends Component {
  @service programScheduleState;

  // A second schedule on the same page (e.g. an archived year's IWST
  // program below its main program) passes `@localDayState={{true}}` so its
  // day pills don't share the selected day with the main program, which
  // keeps it in the programScheduleState service.
  @tracked localSelectedDayIndex = 0;

  get selectedDayIndex() {
    return this.args.localDayState ? this.localSelectedDayIndex : this.programScheduleState.selectedDayIndex;
  }

  get selectedDay() {
    return this.args.days[this.selectedDayIndex];
  }

  isSelected = (index) => index === this.selectedDayIndex;

  // A session is styled as a break (lunch, coffee, social event) when it has
  // neither a speaker nor a talk page. A talk whose speaker is unknown still
  // has a talk page, so it looks like any other talk.
  isBreak = (session) => !session.speaker && !session.talkId;

  @action
  selectDay(index) {
    if (this.args.localDayState) {
      this.localSelectedDayIndex = index;
    } else {
      this.programScheduleState.selectedDayIndex = index;
    }
  }

  <template>
    <div class="program-day-pills">
      {{#each @days as |day index|}}
        <button
          type="button"
          class="program-day-pill {{if (this.isSelected index) 'program-day-pill-active'}}"
          {{on "click" (fn this.selectDay index)}}
        >
          {{day.label}}
        </button>
      {{/each}}
    </div>

    <ol class="program-session-list">
      {{#each this.selectedDay.sessions as |session|}}
        <li class="program-session {{if (this.isBreak session) 'program-session-break'}}">
          <span class="program-session-time">{{session.time}}</span>
          <span class="program-session-body">
            {{#if session.talkId}}
              <LinkTo
                @route="talk"
                @model={{session.talkId}}
                class="program-session-subject program-session-subject-link"
              >{{session.subject}}</LinkTo>
            {{else if session.url}}
              {{! A session with no talk page, e.g. "Show us your project",
                can link to an external page such as a YouTube playlist. }}
              <a
                href={{session.url}}
                class="program-session-subject program-session-subject-link"
                target="_blank"
                rel="noopener noreferrer"
              >{{session.subject}}</a>
            {{else if session.subject}}
              <span class="program-session-subject">{{session.subject}}</span>
            {{else}}
              {{! A bare time slot (the 2027 preview's not-yet-filled talk
                slots) says so, rather than looking like an unfinished page. }}
              <span class="program-session-subject">To be announced</span>
            {{/if}}
            {{#if session.speaker}}
              <span class="program-session-speaker">{{session.speaker}}</span>
            {{/if}}
          </span>
        </li>
      {{/each}}
    </ol>
  </template>
}
