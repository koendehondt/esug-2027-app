import currentEdition from 'esug-2027-app/data/current-edition';
import { startOfDay, startOfDayAfter } from 'esug-2027-app/utils/dates';

// Which phase the Call for Presentations is in on `today`:
//
// - 'not-open': before currentEdition.callOpens
// - 'open':     from callOpens through currentEdition.submissionDeadline
// - 'closed':   from the day after submissionDeadline
//
// Used by the Call for Presentations tile (app/data/home-tiles.js).
export default function callForPresentationsPhase(today) {
  if (today < startOfDay(currentEdition.callOpens)) {
    return 'not-open';
  }
  if (today < startOfDayAfter(currentEdition.submissionDeadline)) {
    return 'open';
  }
  return 'closed';
}
