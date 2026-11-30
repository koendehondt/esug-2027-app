// Local midnight at the start of a 'YYYY-MM-DD' date.
export function startOfDay(isoDate) {
  const [year, month, day] = isoDate.split('-').map(Number);
  return new Date(year, month - 1, day);
}

// Local midnight at the start of the day after a 'YYYY-MM-DD' date.
export function startOfDayAfter(isoDate) {
  const date = startOfDay(isoDate);
  date.setDate(date.getDate() + 1);
  return date;
}

// Whether something that opens on `opensOn` and stays open through
// `lastDay` (both 'YYYY-MM-DD') is 'not-open', 'open' or 'closed' on `today`.
export function openingPhase(today, opensOn, lastDay) {
  if (today < startOfDay(opensOn)) {
    return 'not-open';
  }
  if (today < startOfDayAfter(lastDay)) {
    return 'open';
  }
  return 'closed';
}
