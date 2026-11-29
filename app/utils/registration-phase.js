import currentEdition from 'esug-2027-app/data/current-edition';
import { startOfDay, startOfDayAfter } from 'esug-2027-app/utils/dates';

// Which phase conference registration is in on `today`:
//
// - 'not-open': before currentEdition.registrationOpens
// - 'early':    from registrationOpens until the day before
//               lateRegistrationStarts
// - 'late':     from lateRegistrationStarts through the last conference day
//               (currentEdition.endDate)
// - 'closed':   from the day after the conference
//
// Used by the Conference Registration page (app/templates/registration.gjs)
// and its home page tile (app/data/home-tiles.js).
export default function registrationPhase(today) {
  if (today < startOfDay(currentEdition.registrationOpens)) {
    return 'not-open';
  }
  if (today < startOfDay(currentEdition.lateRegistrationStarts)) {
    return 'early';
  }
  if (today < startOfDayAfter(currentEdition.endDate)) {
    return 'late';
  }
  return 'closed';
}
