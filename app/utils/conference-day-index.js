import currentEdition from 'esug-2027-app/data/current-edition';
import { startOfDay, startOfDayAfter } from 'esug-2027-app/utils/dates';

// Which conference day `today` is, counting from 0 for the first day
// (currentEdition.startDate) through the last (currentEdition.endDate), or
// null when the conference is not on. Matches the order of the day pills on
// the Conference Program page (app/data/program-2027-preview.js).
export default function conferenceDayIndex(today) {
  const start = startOfDay(currentEdition.startDate);
  if (today < start || today >= startOfDayAfter(currentEdition.endDate)) {
    return null;
  }

  let index = 0;
  const nextDay = new Date(start);
  nextDay.setDate(nextDay.getDate() + 1);
  while (today >= nextDay) {
    index += 1;
    nextDay.setDate(nextDay.getDate() + 1);
  }
  return index;
}
