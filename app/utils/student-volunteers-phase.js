import currentEdition from 'esug-2027-app/data/current-edition';
import { openingPhase } from 'esug-2027-app/utils/dates';

// Which phase student volunteer applications are in on `today`:
//
// - 'not-open': before currentEdition.volunteerApplicationsOpen
// - 'open':     from volunteerApplicationsOpen through
//               currentEdition.volunteerApplicationDeadline
// - 'closed':   from the day after volunteerApplicationDeadline
//
// Used by the Call for Student Volunteers page
// (app/templates/student-volunteers.gjs) and tile (app/data/home-tiles.js).
export default function studentVolunteersPhase(today) {
  return openingPhase(today, currentEdition.volunteerApplicationsOpen, currentEdition.volunteerApplicationDeadline);
}
