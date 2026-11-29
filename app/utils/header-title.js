import currentEdition from 'esug-2027-app/data/current-edition';

// Local midnight at the start of a 'YYYY-MM-DD' date.
function startOfDay(isoDate) {
  const [year, month, day] = isoDate.split('-').map(Number);
  return new Date(year, month - 1, day);
}

// The main title above the logo on the home page: "Get ready for" before
// the conference, "Welcome to" from its first day (currentEdition.startDate)
// through its last day (currentEdition.endDate), and "Thanks for joining"
// from the day after. `today` is passed in so tests can pick the date.
export default function headerTitle(today) {
  const start = startOfDay(currentEdition.startDate);
  const dayAfterEnd = startOfDay(currentEdition.endDate);
  dayAfterEnd.setDate(dayAfterEnd.getDate() + 1);

  if (today < start) {
    return 'Get ready for';
  }
  if (today < dayAfterEnd) {
    return 'Welcome to';
  }
  return 'Thanks for joining';
}
