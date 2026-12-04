import Route from '@ember/routing/route';
import { service } from '@ember/service';

// Shared by every archived conference (the 1993 summer school through the most recently
// archived year) -- previously one hardcoded route per year (esug2015.js,
// esug2016.js, ...). See app/templates/archive.gjs and
// app/services/archive.js.
// Nominees are listed alphabetically by title (Koen), whatever their order
// in the year's JSON, which follows that year's esug.org page.
const byTitle = new Intl.Collator('en', { sensitivity: 'base', numeric: true });

function sortedAwards(awards) {
  if (!awards?.nominees) {
    return awards;
  }
  return { ...awards, nominees: [...awards.nominees].sort((a, b) => byTitle.compare(a.title, b.title)) };
}

export default class ArchiveRoute extends Route {
  @service archive;
  @service programScheduleState;

  async model(params) {
    const year = Number(params.year);
    const entry = await this.archive.loadYear(year);

    return {
      year,
      ...entry,
      awards: sortedAwards(entry?.awards),
      backRoute: this.programScheduleState.archiveEntryRoute,
    };
  }

  activate() {
    const year = Number(this.paramsFor('archive').year);
    this.programScheduleState.lastProgramRoute = 'archive';
    this.programScheduleState.lastProgramModels = [year];
  }
}
