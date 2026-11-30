import currentEdition from 'esug-2027-app/data/current-edition';
import { openingPhase } from 'esug-2027-app/utils/dates';

// Which phase Technology Award Competition submission is in on `today`:
//
// - 'not-open': before currentEdition.awardSubmissionOpens
// - 'open':     from awardSubmissionOpens through
//               currentEdition.awardSubmissionDeadline
// - 'closed':   from the day after awardSubmissionDeadline
//
// Used by the Technology Award Competition page (app/templates/award.gjs)
// and tile (app/data/home-tiles.js).
export default function awardPhase(today) {
  return openingPhase(today, currentEdition.awardSubmissionOpens, currentEdition.awardSubmissionDeadline);
}
