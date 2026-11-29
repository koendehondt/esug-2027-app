import currentEdition from 'esug-2027-app/data/current-edition';
import { startOfDay, startOfDayAfter } from 'esug-2027-app/utils/dates';

// The main title above the logo on the home page: "Get ready for" before
// the conference, "Welcome to" from its first day (currentEdition.startDate)
// through its last day (currentEdition.endDate), and "Thanks for joining"
// from the day after. `today` is passed in so tests can pick the date.
export default function headerTitle(today) {
  if (today < startOfDay(currentEdition.startDate)) {
    return 'Get ready for';
  }
  if (today < startOfDayAfter(currentEdition.endDate)) {
    return 'Welcome to';
  }
  return 'Thanks for joining';
}
