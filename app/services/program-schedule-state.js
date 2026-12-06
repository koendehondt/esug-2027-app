import Service from '@ember/service';
import { tracked } from '@glimmer/tracking';

// Holds which day pill is selected on the Conference Program page, and
// which program page (the current edition's preview at "program", or an
// archived conference's page, "archive") was last visited. This lives in
// a service (rather than the component's own state) so it survives
// navigating away to a talk's detail page and back -- the component gets
// torn down and rebuilt on each visit, but the service is a singleton for
// the app's lifetime.
//
// `lastProgramRoute` (plus `lastProgramModels`, its route's dynamic
// segment values, if any -- e.g. `[2026]` for the archive route, `[]` for
// the program/presentations routes) lets the talk detail page's back link
// return to whichever program page the visitor actually came from,
// instead of always going to the current edition's preview. It stays null
// until a program page is visited, so a talk page opened directly by its
// URL links back to its own year's archive instead (see
// app/templates/talk.gjs).
//
// `archiveEntryRoute` does the same job for the archive page's back link:
// an archived conference can be reached either from the home page's tiles
// or from the Past Conferences page, so its own back link needs to return
// to whichever of those the visitor actually came from rather than always
// going home. The "index" and "past-conferences" routes each set this in
// their own `activate()` hook; the archive route reads it in `model()`
// (before overwriting `lastProgramRoute`/`lastProgramModels` with its own
// values) so its template can link back to the right place.
//
// `presentationSearchQuery` is the text typed into the Presentation
// Archive's search box (app/components/presentation-search.gjs), kept here
// for the same reason as `selectedDayIndex`: so that opening a talk from
// the search results and coming back shows the same search, instead of an
// empty box and the full list. `showEsugPresentations` and
// `showIwstPresentations` are the two checkboxes below that search box (the
// main ESUG conference's talks, and the IWST papers), kept for the same
// reason.
export default class ProgramScheduleStateService extends Service {
  @tracked selectedDayIndex = 0;
  @tracked lastProgramRoute = null;
  @tracked lastProgramModels = [];
  @tracked archiveEntryRoute = 'index';
  @tracked presentationSearchQuery = '';
  @tracked showEsugPresentations = true;
  @tracked showIwstPresentations = false;
}
