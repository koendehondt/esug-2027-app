// Flattened, searchable index of every ESUG presentation with a scheduled
// session, and every IWST paper, across the given archived conferences, for
// the Presentations search page (app/templates/presentations.gjs) and the
// talk page. The year records are the full per-year archive data, loaded at runtime by the
// `archive` service (app/services/archive.js), which also caches the result.
//
// Built by walking each archived year's `program` (day -> sessions), which
// already carries the presentation title (`subject`), `speaker`, and
// `time` -- the same fields program-schedule.gjs renders, and the same
// title used in that year's `talks`, so there's no need to also read
// `talks` here.
//
// Sessions without a `speaker` are breaks/social slots and are excluded --
// they aren't presentations. Sessions with a `speaker` but no `talkId`
// are included with their title, speaker, and date/time, just without a
// link to a talk page.
//
// Each archived year's `program` only carries day-of-week/day-of-month
// *labels* (e.g. "Tue 1"), not full calendar dates, so each year's own
// `dayDates` (full ISO dates, matched by day position) is used instead --
// see public/data/archive/<year>.json and app/data/archive/SOURCES.md for
// where those dates came from.

const DATE_FORMATTER = new Intl.DateTimeFormat('en-GB', {
  weekday: 'short',
  day: 'numeric',
  month: 'short',
  year: 'numeric',
  timeZone: 'UTC',
});

function formatDate(isoDate) {
  return DATE_FORMATTER.format(new Date(`${isoDate}T00:00:00Z`));
}

// Sorting key that ignores special characters like parentheses, colons, and
// dashes, so e.g. "(Turbo)Phausto: news from the pit lane" sorts as if it
// were written "TurboPhausto news from the pit lane" -- alongside the other
// T titles -- instead of jumping to the front of the list because "(" sorts
// before every letter. It also drops a leading multi-part marker like
// "(1/2)" or "(2/2)" (used on talks split across two schedule slots, e.g.
// ESUG 2015's "(1/2) Reflectivity: Behavioral Reflection in Pharo") so
// those sort under the talk's actual title rather than jumping to the
// front under "1"/"2". Computed once per presentation and stored as its
// `sortKey` field (rather than recomputed on every comparison during
// sort); the original title is still displayed as-is.
//
// Two presentations can share the exact same title across different years
// (e.g. a recurring "Company Update" talk) -- see buildPresentations()
// below for how those ties are broken deterministically.
function sortKey(title) {
  return title
    .replace(/^\(\d+\/\d+\)\s*/, '')
    .replace(/[^\p{L}\p{N}\s]/gu, '')
    .replace(/\s+/g, ' ')
    .trim();
}

export function buildPresentations(archiveYears) {
  const presentations = [];

  for (const entry of archiveYears) {
    const { year, program, dayDates } = entry;

    program.forEach((day, dayIndex) => {
      const isoDate = dayDates[dayIndex];

      for (const session of day.sessions) {
        if (!session.speaker) {
          continue; // breaks / social slots, not presentations
        }

        presentations.push({
          talkId: session.talkId,
          title: session.subject,
          sortKey: sortKey(session.subject),
          speaker: session.speaker,
          year,
          date: formatDate(isoDate),
          time: session.time,
          isIwst: false,
        });
      }
    });

    presentations.push(...iwstPresentations(entry));
  }

  // Same title and year: the main-program talk before the IWST paper.
  presentations.sort(
    (a, b) => a.sortKey.localeCompare(b.sortKey) || a.year - b.year || Number(a.isIwst) - Number(b.isIwst),
  );

  return presentations;
}

// The IWST papers of a year's `iwstProgram`, with the same fields as a
// main-program talk and `isIwst: true`. As in the main program, entries
// without a `speaker` (IWST session headings such as "Session 1A") are not
// papers and are left out; papers without a `talkId` are kept, just without
// a link to a talk page.
//
// An IWST day's position doesn't match the main program's, so its date is
// found by the day of the month in its label ("Tue 14" -> the dayDates entry
// ending in 14). IWST 2014's days are labelled by room instead ("Track 1
// (FW11)"), so its papers have no date. IWST papers have no time of their
// own: a paper takes the time of the session it is in, i.e. the latest time
// listed above it that day.
function iwstPresentations({ year, iwstProgram, dayDates }) {
  const presentations = [];

  for (const day of iwstProgram ?? []) {
    const dayOfMonth = Number(day.label.match(/(\d+)$/)?.[1]);
    const isoDate = dayDates.find((date) => Number(date.slice(-2)) === dayOfMonth);
    let sessionTime = '';

    for (const session of day.sessions) {
      sessionTime = session.time || sessionTime;
      if (session.speaker) {
        presentations.push({
          talkId: session.talkId,
          title: session.subject,
          sortKey: sortKey(session.subject),
          speaker: session.speaker,
          year,
          date: isoDate ? formatDate(isoDate) : undefined,
          time: sessionTime,
          isIwst: true,
        });
      }
    }
  }

  return presentations;
}

// The scheduled session of a talk in one archived year: its main-program
// presentation or its IWST paper.
export function findScheduledTalk(entry, talkId) {
  return buildPresentations([entry]).find((presentation) => presentation.talkId === talkId);
}
