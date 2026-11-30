import currentEdition from 'esug-2027-app/data/current-edition';
import { openingPhase } from 'esug-2027-app/utils/dates';

// Which phase Show Us Your Project demo registration is in on `today`:
//
// - 'not-open': before currentEdition.showcaseOpens
// - 'open':     from showcaseOpens through currentEdition.showcaseDeadline
// - 'closed':   from the day after showcaseDeadline
//
// Used by the Show Us Your Project page (app/templates/showcase.gjs) and
// tile (app/data/home-tiles.js).
export default function showcasePhase(today) {
  return openingPhase(today, currentEdition.showcaseOpens, currentEdition.showcaseDeadline);
}
