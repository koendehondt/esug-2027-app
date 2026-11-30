import currentEdition from 'esug-2027-app/data/current-edition';
import { openingPhase } from 'esug-2027-app/utils/dates';

// Which phase the Call for Presentations is in on `today`:
//
// - 'not-open': before currentEdition.callOpens
// - 'open':     from callOpens through currentEdition.submissionDeadline
// - 'closed':   from the day after submissionDeadline
//
// Used by the Call for Presentations page and tile.
export default function callForPresentationsPhase(today) {
  return openingPhase(today, currentEdition.callOpens, currentEdition.submissionDeadline);
}
