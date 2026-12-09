import Route from '@ember/routing/route';
import { service } from '@ember/service';
import conferenceDayIndex from 'esug-2027-app/utils/conference-day-index';

export default class ProgramRoute extends Route {
  @service programScheduleState;
  @service clock;
  @service remoteContent;

  // During the conference the page opens on today's day pill. Coming back
  // from a talk's page keeps the day the visitor had picked.
  beforeModel(transition) {
    if (transition.from?.name === 'talk') {
      return;
    }
    const todayIndex = conferenceDayIndex(this.clock.now());
    if (todayIndex !== null) {
      this.programScheduleState.selectedDayIndex = todayIndex;
    }
  }

  activate() {
    this.programScheduleState.lastProgramRoute = 'program';
    this.programScheduleState.lastProgramModels = [];
    // Shows the bundled program at once and the website's copy, if any,
    // when it arrives (app/services/remote-content.js).
    this.remoteContent.refreshProgram2027();
  }
}
