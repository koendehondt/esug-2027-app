# Archive data sources

Where each archived year's `<year>.json` program and talk data came from, preserved from the header comments of the original `program-YYYY.js` / `talks-YYYY.js` files (now retired -- see app/data/archive/index.js) during the migration to `<year>.json` files (since moved to public/data/archive/<year>.json, so they load on demand instead of being bundled).

## Known gaps

What the archive does not have, as surveyed on 2026-12-03. There was no conference in 2020 and 2021.

- **Abstracts:** none survive for 1993-1995, 2001 and 2012; only some talks have one in 1996, 2000, 2003 and 2004.
- **Speaker bios:** almost none before 2004; few in 2003 and 2005.
- **Slides:** none are linked for 1993, 1994 and 1998; only a few for 1995, 1996, 1997, 1999, 2001 and 2015.
  `ESUG1998/Inter-operabable Server Smalltalk.pdf` (and its .ppt) matches no 1998 talk, so it is not linked.
- **Videos:** none are linked before 2008, nor for 2012.
- **Niall Ross reports:** https://archive.esug.org/ReportsFromNiallRoss/ has none for 1993-1998, 2011, 2013, 2014 and
  2016 onward.
- **Awards:** none before 2006 (the 2005 winners page is not in the Pier export).
- **IWST:** a full IWST program exists for 2009-2012, 2014-2019, 2024 and 2025; 2013, 2022, 2023 and 2026 link IWST
  only as a side event. 2015-2019 have no other side events (such as Camp Smalltalk), so their archive pages have no
  Side Events section.

## 2026

### program-2026.js

```
Schedule from ESUG 2026, shown on the ESUG 2026 Archive's Conference
Program section. Source: https://esug.org/2026-Conference/agenda.html

Sessions without a `speaker` are breaks/social slots, rendered differently
in the UI (see app/components/program-schedule.gjs).
```

### talks-2026.js

```
Talk abstracts and speaker bios for the ESUG 2026 reference program,
sourced from the Pillar talk files at
https://github.com/ESUG/esug.github.io/tree/source/2026-Conference/talks

Keyed by a slug derived from each talk's source filename. Linked from
app/data/program-2026.js sessions via their optional `talkId` field, and
looked up by app/routes/talk.js for the talk detail page.

Each paragraph is an array of "runs" -- plain text segments, or link
segments ({ text, url }) for the handful of inline links in the original
Pillar markup (e.g. project URLs in speaker bios).
```

## 2025

### program-2025.js

```
Schedule from ESUG 2025, shown on the ESUG 2025 Archive's Conference
Program page. Source: https://esug.org/2025-Conference/agenda.html

Sessions without a `speaker` are breaks/social slots, rendered differently
in the UI (see app/components/program-schedule.gjs). A handful of sessions
have a `speaker` but no `talkId` because neither a slide deck nor an
abstract could be found for them (see app/data/talks-2025.js).
```

### talks-2025.js

```
Talk titles, abstracts, speaker bios, and slide links for the ESUG 2025
Archive's Conference Program page.

Abstracts and bios are sourced from the Pillar talk files at
https://github.com/ESUG/esug.github.io/tree/source/2025-Conference/talks
(light copy-edits only: obvious typos fixed, logistics notes to the
organizers dropped). Presenter names come from the schedule
(app/data/program-2025.js) rather than being duplicated here.

Presentation slide links point at the PDFs hosted in the ESUG 2025 slide
archive: https://archive.esug.org/ESUG2025 (day1-day4 folders). A few
talks have neither an abstract nor slides available, and are omitted
below (only a title is shown on their talk page).

Video IDs point at the ESUG 2025 YouTube playlist:
https://www.youtube.com/playlist?list=PLJ5nSnWzQXi94CahnvTIO0F69oOdGJ3Xb
A couple of talks (Druid, the Code in the Corridor music performance)
have no matching recording in the playlist.

Each paragraph is an array of "runs" -- plain text segments, or link
segments ({ text, url }) for inline links in the original Pillar markup.
```

## 2024

### program-2024.js

```
Schedule from ESUG 2024, shown on the ESUG 2024 Archive's Conference
Program page. Source: https://esug.org/2024-Conference/agenda.html

Sessions without a `speaker` are breaks/social slots, rendered differently
in the UI (see app/components/program-schedule.gjs). A handful of sessions
have a `speaker` but no `talkId` because neither a slide deck nor an
abstract could be found for them (see app/data/talks-2024.js).
```

### talks-2024.js

```
Talk titles, abstracts, speaker bios, and slide links for the ESUG 2024
Archive's Conference Program page.

Abstracts and bios are sourced from the Pillar talk files at
https://github.com/ESUG/esug.github.io/tree/source/2024-Conference/talks
(light copy-edits only: obvious typos fixed). Presenter names come from
the schedule (app/data/program-2024.js) rather than being duplicated
here.

Presentation slide links point at the files hosted in the ESUG 2024 slide
archive: https://archive.esug.org/ESUG2024 (day1-day4 folders). A few
talks were given without slides, and a few have neither slides nor an
abstract available -- those are omitted below (only a title is shown on
their talk page).

Each paragraph is an array of "runs" -- plain text segments, or link
segments ({ text, url }) for inline links in the original Pillar markup.
```

## 2023

### program-2023.js

```
Schedule from ESUG 2023, shown on the ESUG 2023 Archive's Conference
Program page. Source: https://esug.org/2023-Conference/agenda.html

Sessions without a `speaker` are breaks/social slots, rendered differently
in the UI (see app/components/program-schedule.gjs). A handful of sessions
have a `speaker` but no `talkId` because neither a slide deck nor an
abstract could be found for them (see app/data/talks-2023.js).
```

### talks-2023.js

```
Talk titles, abstracts, speaker bios, and slide links for the ESUG 2023
Archive's Conference Program page.

Abstracts and bios are sourced from the Pillar talk files at
https://github.com/ESUG/esug.github.io/tree/source/2023-Conference/talks
(light copy-edits only: obvious typos fixed). Presenter names come from
the schedule (app/data/program-2023.js) rather than being duplicated
here.

Presentation slide links point at the files hosted in the ESUG 2023 slide
archive: https://archive.esug.org/ESUG2023 (day1-day5 folders). A few
talks were given without slides, and a few have neither slides nor an
abstract available -- those are omitted below (only a title is shown on
their talk page).

Each paragraph is an array of "runs" -- plain text segments, or link
segments ({ text, url }) for inline links in the original Pillar markup.
```

## 2022

### program-2022.js

```
Schedule from ESUG 2022, shown on the ESUG 2022 Archive's Conference
Program page. Source: https://esug.org/2022-Conference/agenda.html

Sessions without a `speaker` are breaks/social slots, rendered differently
in the UI (see app/components/program-schedule.gjs). A handful of sessions
have a `speaker` but no `talkId` because neither a slide deck nor an
abstract could be found for them (see app/data/talks-2022.js).
```

### talks-2022.js

```
Talk titles, abstracts, speaker bios, and slide links for the ESUG 2022
Archive's Conference Program page.

Abstracts and bios are sourced from the Pillar talk files at
https://github.com/ESUG/esug.github.io/tree/source/2022-Conference/talks
(light copy-edits only: obvious typos fixed). Presenter names come from
the schedule (app/data/program-2022.js) rather than being duplicated
here.

Presentation slide links point at the files hosted in the ESUG 2022 slide
archive: https://archive.esug.org/ESUG2022 (01Monday-05Friday folders). A
few talks were given without slides, and a few have neither slides nor an
abstract available -- those are omitted below (only a title is shown on
their talk page).

Each paragraph is an array of "runs" -- plain text segments, or link
segments ({ text, url }) for inline links in the original Pillar markup.
```

## 2019

### program-2019.js

```
Schedule from ESUG 2019, shown on the ESUG 2019 Archive's Conference
Program page. Source: the conference's public Google Calendar (Main Track
.ics feed) -- ESUG 2019 predates the agenda-page format used from 2022
onward, so there is no https://esug.org/2019-Conference/agenda.html to
scrape. Session titles are the calendar's own (sometimes abbreviated)
labels; see app/data/talks-2019.js for each talk's full title/abstract.

Wed 28 (day-3) ran two parallel tracks (Room A / Room B) for most of the
day -- unlike every other archived year, which is single-track. Both
sessions are listed at their shared time slot, annotated '(Track A)' /
'(Track B)', since the shared ProgramSchedule component only renders one
flat list per day.

Sessions without a `speaker` are breaks/social slots, rendered differently
in the UI (see app/components/program-schedule.gjs). 'Pharo IoT: Present
and Future' (Wed 28, Track B) had no linked talk file in the calendar --
its `talkId`/`speaker` and app/data/talks-2019.js entry were filled in
later from its slide deck's title slide
(https://archive.esug.org/ESUG2019/03Wednesday/room-B/5-Pharo%20IoT.pdf),
which is also why it sits outside the day's normal numbering (319,
added after 301-318 were already assigned).
```

### talks-2019.js

```
Talk titles, abstracts, and speaker bios for the ESUG 2019 Archive's
Conference Program page.

ESUG 2019 predates the archive.esug.org agenda-page/slide-index and
YouTube-playlist organization used from 2022 onward, so `presentationUrl`
and `videoId` here were assembled by hand rather than scraped in bulk:

- `presentationUrl`: matched from https://archive.esug.org/ESUG2019/,
which does host per-day (and per-room, for Wed 28's two tracks) PDF
folders -- just not linked from an agenda.html page. Talks were matched
to PDFs by day/room position, spot-checked by fetching a sample of the
PDFs and confirming their title slides.
- `videoId`: matched from the conference's YouTube playlist
(youtube.com/playlist?list=PLJ5nSnWzQXi8DPNpy1jCkjE4yE0WUtDP2) by
matching each video's title against the talk it corresponds to (titles
sometimes differ slightly from the calendar/Pillar-file title -- e.g.
"Kutoa: Programming the Web in Smalltalk" for 109-daws, whose PDF is
literally named accordingly). Only 52 of the 61 catalogued talks have a
video: none of Wed 28's Room B (Track B) talks were recorded/uploaded,
and 403-hins-2019-polymath-updates has no video either.

Everything else (title/abstract/bio) is sourced from the Pillar talk
files at
https://github.com/ESUG/esug.github.io/tree/source/2019-Conference/talks
(light copy-edits only: obvious typos fixed). Presenter names come from
the schedule (app/data/program-2019.js) rather than being duplicated
here.

Each paragraph is an array of "runs" -- plain text segments, matching
the shape used by the other talks-YYYY.js files (no inline links were
carried over from the source Pillar markup for this year).
```

## 2018

### program-2018.js

```
Schedule from ESUG 2018, shown on the ESUG 2018 Archive's Conference
Program page. Source: the conference's public Google Calendar (Main Track
.ics feed, provided directly by Koen as schedule.ics) -- ESUG 2018
predates the agenda-page format used from 2022 onward, so there is no
https://esug.org/2018-Conference/agenda.html to scrape. Unlike ESUG 2019's
calendar, most ESUG 2018 calendar entries carry the talk's full
title/abstract/bio directly in the DESCRIPTION field, so that is the
primary source for app/data/talks-2018.js too (see its header comment).

Thu 13 (day-4) ran two parallel tracks for its late-morning block
(11:00-13:00) -- unlike every other day, which is single-track. Both
sessions are listed at their shared time slot, annotated '(Track A)' /
'(Track B)', since the shared ProgramSchedule component only renders one
flat list per day. Track assignment follows the numbering used by the
official slide archive (https://archive.esug.org/ESUG2018/04-Thursday/),
which is otherwise unlabelled by room.

Mon 10 (day-1) had a similar parallel block from 16:45-18:45: a
hands-on "Tutorial: AI for Dummies" (Track A) ran alongside three
regular talk slots plus Teaching ICT Trends in Pharo (all Track B). The
tutorial has no matching slide deck in the official archive
(https://archive.esug.org/ESUG2018/01-Monday/) and wasn't in the
YouTube playlist either, so it carries no `presentationUrl`/`videoId`.

The calendar also included a couple of side-track sessions not part of
the main numbered program -- excluded here, matching how IWST (the
co-located International Workshop on Smalltalk Technologies) is
excluded from every other archived year: Registration, and IWST itself
(Tue 11, Thu 13, Fri 14).

Sessions without a `speaker` are breaks/social slots, rendered
differently in the UI (see app/components/program-schedule.gjs). 'Brick'
(Mon 10) was a real talk but its calendar entry and the archive's
info.txt both omit a speaker name, and no external source could confirm
one, so it is listed without a `speaker`/`talkId` rather than guessing.
```

### talks-2018.js

```
Talk titles, abstracts, and speaker bios for the ESUG 2018 Archive's
Conference Program page.

ESUG 2018 predates the archive.esug.org agenda-page/slide-index and
YouTube-playlist organization used from 2022 onward, so this data was
assembled by hand rather than scraped in bulk:

- title/abstractParagraphs/bioParagraphs: sourced directly from the
conference's public Google Calendar (Main Track .ics feed, provided
directly by Koen as schedule.ics), whose DESCRIPTION field carries each
talk's speaker(s), abstract, and bio inline (unlike ESUG 2019's
calendar, which only links out to GitHub Pillar files). Light copy-edits
only (obvious typos fixed, HTML stripped, labels like ""Abstract:""
removed), matching the convention used for other years. 'GemStone
Roadmap' and 'Pharo IoT' had no DESCRIPTION at all -- their title and
speakers were instead read off their slide decks' title slides.
- `presentationUrl`: matched from https://archive.esug.org/ESUG2018/
(day folders 01-Monday..05-Friday, numbered in schedule order), which
hosts per-talk folders with the deck (PDF) and an info.txt. Not every
talk has a PDF -- a few were demos ("DemoOnly.txt") or never received
their slides ("MISSING" in the folder name).
- `videoId`: matched from the conference's YouTube playlist
(youtube.com/playlist?list=PLJ5nSnWzQXi9RhA8zyKw_qelUpVVlumV9, 25
videos) by title (titles sometimes differ slightly from the calendar
title, e.g. "PharoThings: Playing with Sensors on Raspberry PI" for the
Pharo IoT talk). Only 24 of the 49 catalogued talks have a video; the
25th playlist entry is the Welcome session, which has no talkId.

Presenter names come from the schedule (app/data/program-2018.js) rather
than being duplicated here.

Each paragraph is an array of "runs" -- plain text segments, matching
the shape used by the other talks-YYYY.js files.
```

## 2017

### program-2017.js

```
Schedule from ESUG 2017, shown on the ESUG 2017 Archive's Conference
Program page. Source: the conference's public Google Calendar (Main
Track .ics feed, calendar id
1b6gsg4lfp8nkuicn3clljjtn8@group.calendar.google.com) -- the same
calendar embedded by https://esug.org/2017-Conference/monday.html (and
tuesday/wednesday/thursday/friday.html), which carry no other content of
their own. ESUG 2017 predates the agenda-page format used from 2022
onward, so there is no https://esug.org/2017-Conference/agenda.html to
scrape either. Most calendar entries carry the talk's full
title/abstract/bio directly in the DESCRIPTION field, so that is the
primary source for app/data/talks-2017.js too (see its header comment).

Excluded from the main program, matching how IWST (the co-located
International Workshop on Smalltalk Technologies) and Registration are
excluded from every other archived year: Registration (Mon 4), IWST
itself (Tue 5, Thu 7), and Camp Smalltalk (Sun 3 September, the day
before the conference proper -- not one of the 4-8 September conference
days).

Sessions without a `speaker` or a `talkId` are breaks/social slots,
rendered differently in the UI (see app/components/program-schedule.gjs;
before December 2026 every session without a `speaker` was styled as a
break, even one with a talk page). Two real talks -- 'Bloc new
hands-on' (Thu 7) and 'Dimensional Analysis' (Fri 8) -- have a
confirmed video (see talks-2017.js) but no confirmed speaker in the
calendar entry, the ESUG 2017 YouTube playlist, or a web search, so
they keep their `talkId`/video but no `speaker`, rather than guessing.
Three more were in the same situation until December 2026, when their
slides appeared on archive.esug.org and the title slides named the
speaker: 'Cargo' (Thu 7; cargo.pdf, "Christophe Demarey, ESUG 2017,
Maribor, Slovenia"), 'Moose reloaded' (Tue 5;
moldable-metamodels-for-moose.pdf, "Pavel Krivanek, Inria Nord Europe,
RMoD") and 'Understanding the Pharo Dev Process' (Fri 8;
understanding-the-pharo-dev-process.pdf, "Guille Polito, CNRS &
Inria", listed as Guillermo Polito, the app's usual spelling).
'GemStone/64
company and business update' (Wed 6) shares its calendar DESCRIPTION
with the following 'GemStone/64 update and roadmap' session (one
entry names both Dan Ware's business update and Norm Green's product
roadmap); Dan Ware is listed as its speaker, and the shared
abstract/bios and the one matching video live on the roadmap talk.
Until December 2026 the business update had no `talkId`; it now has
one (`300-ware-gemstone-64-company-and-business-update`) whose talk
page only links Dan Ware's slides (see talks-2017.js's header comment).

The ESUG 2017 YouTube playlist
(youtube.com/playlist?list=PLJ5nSnWzQXi_THfKwhzxFwbXy00YTi0uv, 34
videos) also has two talks -- 'Iceberg' and 'PharoJS' -- that don't
appear in the calendar at all (the official day pages only embed the
same calendar, so there's no independent schedule to cross-check
against). With no source confirming which day/time they were given,
they are omitted here rather than guessing a slot.

Until December 2026 https://archive.esug.org/ESUG2017/ only had the venue
map. On 2 December 2026 someone uploaded the slides there, in day
folders 01-Monday/ ... 05-Friday/ (31 PDFs, named after the matching
'esug' SlideShare deck slugs); see talks-2017.js's header comment for
how they map to talks.
```

### talks-2017.js

```
Talk titles, abstracts, and speaker bios for the ESUG 2017 Archive's
Conference Program page.

ESUG 2017 predates the archive.esug.org agenda-page/slide-index and
YouTube-playlist organization used from 2022 onward, so this data was
assembled by hand rather than scraped in bulk:

- title/abstractParagraphs/bioParagraphs: sourced directly from the
conference's public Google Calendar (Main Track .ics feed, calendar id
1b6gsg4lfp8nkuicn3clljjtn8@group.calendar.google.com -- the same
calendar embedded by https://esug.org/2017-Conference/monday.html and
its Tue-Fri equivalents), whose DESCRIPTION field carries each talk's
speaker(s), abstract, and bio inline (matching the ESUG 2018 calendar,
not ESUG 2019's, which only links out to GitHub Pillar files). Light
copy-edits only (obvious typos fixed, HTML stripped, labels like
"Abstract:"/"Bio:"/"First Name:" removed), matching the convention used
for other years. Five talks -- 'Moose reloaded', 'Cargo', 'Bloc new
hands-on', 'Dimensional Analysis' and 'Understanding the Pharo Dev
Process' -- had no DESCRIPTION at all; they keep their confirmed
`videoId` but no abstract/bio (see program-2017.js's header comment for
why they also carry no speaker).
- `videoId`: matched from the conference's YouTube playlist
(youtube.com/playlist?list=PLJ5nSnWzQXi_THfKwhzxFwbXy00YTi0uv, 34
videos) by title (read via the built-in Browser pane's JS execution
against each `a[aria-label]` playlist-row link, since titles sometimes
differ slightly from the calendar title, e.g. "An Introduction to the
Cargo Package Manager" for 'Cargo'). 29 of the 32 talks below have a
video; the rest ('When Smalltalk images get large', 'Calypso
underhood', 'ReStore for Dolphin -- Improved Query Block Analyser')
were never uploaded. Two further playlist videos ('Iceberg',
'PharoJS') couldn't be matched to any calendar session at all -- see
program-2017.js's header comment.
- `slideshareUrl` (formerly `presentationUrl`; moved in November 2026 when
every year got a separate `slideshareUrl`, see PROJECT-SUMMARY.md's
"SlideShare links on talk pages"): no slide archive exists for ESUG 2017 on
archive.esug.org, so these link directly to the matching deck on the
'esug' SlideShare account (a real PDF/PPTX file, since Koen has a
SlideShare account and downloaded these himself once signed in --
downloading is otherwise gated behind account signup and what looks
like a paid Scribd trial). Candidates were found by web-searching each
talk's title/speaker (SlideShare's own in-site search does not
reliably index decks this old), but the 'esug' account turned out to
have re-uploaded similarly- or identically-titled decks from *other*
ESUG years under the same slug pattern (confirmed by reading each
deck's own title slide, which usually names its conference/year) --
five otherwise-plausible title/speaker matches were discarded once
opened because the deck itself said ESUG 2015, 2016, 2019 or 2022, or
(for 'Cargo') "Pharo Days 2017" rather than ESUG 2017: 'Running Pharo
on the GemStone VM', 'GemStone/64 update and roadmap', 'VA Smalltalk
Product Update and Roadmap', 'Bloc new hands-on', and 'Cargo'. Only 9
of the 32 talks below have a confirmed `presentationUrl`; each was
verified against its own title slide (explicit "ESUG 2017"/date, or a
filename Koen's download produced that itself contains "esug2017")
before being kept, and the two Calypso talks additionally have
slideshow IDs in the same narrow numeric range as the other 2017
decks, consistent with a single post-conference upload batch. (When
written, archive.esug.org had no ESUG 2017 slides; see `presentationUrl`
below.)
- `presentationUrl` (added December 2026): the PDFs uploaded on
2 December 2026 to https://archive.esug.org/ESUG2017/<NN-Day>/<slug>.pdf.
Each file is named after an 'esug' SlideShare deck slug, so each was
matched to the talk whose `slideshareUrl` has the same slug; 17 talks
got one. The title slides of 'Running Pharo on the GemStone VM' and
'Cargo' (whose SlideShare decks were in doubt above) were checked and
both say ESUG 2017. The Mon 4 'Welcome' and 'Pharo consortium V20'
sessions got talk pages of their own (`100-welcome`,
`108-bera-pharo-consortium-v20`) so their PDFs
(2017-esug-welcome-maribor.pdf, pharo-consortium-v20.pdf) could be
linked; they carry only a title and `presentationUrl`. The consortium
deck's title slide ("Pharo consortium: Getting pro to deliver more")
names Clément Béra and Esteban Lorenzano, who are now that session's
`speaker`; the welcome slides name no one, so Welcome has no `speaker`
(and therefore, like 'Moose reloaded', no date/time on its talk page).
Dan Ware's 'GemTalk Systems Overview'
(gemstone64-company-and-business-update.pdf; its title slide names Dan
Ware, September 2017) is linked from a new talk page for the Wed 6
'GemStone/64 company and business update' session
(`300-ware-gemstone-64-company-and-business-update`), which keeps the
calendar's session title and carries only a `presentationUrl`.
'Seaside based custom ERP system' (Bob Nemec, Tue 5) links
trax-technical-highlights.pdf: its title slide reads "TRAX technical
highlights, Bob Nemec", and the talk's abstract describes TRAX, HTS's
Seaside ERP system. It has no SlideShare deck, so it wasn't found by
slug matching.

The other 10 PDFs have no talk page here: 'Iceberg' (not in the
calendar, see program-2017.js, and not linked), and nine IWST papers in
the Tue 5 and Thu 7 folders, which are linked from their IWST 2017
talk pages instead (see "Awards and IWST 2015-2019" below).

Presenter names come from the schedule (app/data/program-2017.js) rather
than being duplicated here.

Each paragraph is an array of "runs" -- plain text segments, matching
the shape used by the other talks-YYYY.js files.
```

## 2016

### program-2016.js

```
Schedule from ESUG 2016, shown on the ESUG 2016 Archive's Conference
Program page. Source: the conference's public Google Calendar (Main
Track .ics feed, calendar id 8tt9grjos12ool4hqrpifjle9s@group.calendar.google.com
-- the same calendar Koen linked directly). ESUG 2016 predates the
agenda-page format used from 2022 onward, so there is no
https://esug.org/2016-Conference/agenda.html to scrape either. Most
calendar entries carry the talk's full title/abstract/bio directly in
the DESCRIPTION field, so that is the primary source for
app/data/talks-2016.js too (see its header comment).

Excluded from the main program, matching how IWST (the co-located
International Workshop on Smalltalk Technologies) and Registration are
excluded from every other archived year: Registration (Sun 21 and Mon
22), IWST itself (Tue 23, Wed 24, Thu 25), and Camp Smalltalk (Sun 21
August, the day before the conference proper).

Sessions without a `speaker` are breaks/social slots, rendered
differently in the UI (see app/components/program-schedule.gjs). Two
talks -- 'Pharo Update' (Wed 24) and 'Pillar: one language for all
supports' (Fri 26) -- keep their `talkId` but no `speaker`: the calendar
carries no DESCRIPTION naming a presenter for either, the ESUG 2016
slide archive's own Info.txt files don't name one either, and no other
source (the SlideShare deck's own slides, the YouTube upload) confirms
one, so none is guessed. 'Pharo Update' is a general Pharo-consortium
community update rather than a single-speaker talk (its deck's closing
slide reads "Pharo Pro | Talk to us :) | Esteban and me are here to talk
to you", implying a co-presenter alongside Esteban Lorenzano, but that
co-presenter isn't named anywhere).

Unlike ESUG 2017-2019, ESUG 2016 *does* have a real slide archive at
https://archive.esug.org/ESUG2016/ (day folders with a further
time-slot subfolder per session), each with an Info.txt/Infos.txt
naming the SlideShare deck, PDF, and YouTube link -- see
talks-2016.js's header comment for how those were used.

'Welcome' (Mon 22) has its own talk page (`101-duca-welcome`) even
though its calendar entry carries no DESCRIPTION -- Koen identified its
YouTube video (https://youtu.be/4GxBJeAAYh0) and speaker (Stéphane
Ducasse) directly, and its slide-archive folder has a matching PDF.
```

### talks-2016.js

```
Talk titles, abstracts, and speaker bios for the ESUG 2016 Archive's
Conference Program page.

ESUG 2016 predates the archive.esug.org agenda-page organization used
from 2022 onward, so this data was assembled from two sources:

- title/abstractParagraphs/bioParagraphs: sourced directly from the
conference's public Google Calendar (Main Track .ics feed, calendar id
8tt9grjos12ool4hqrpifjle9s@group.calendar.google.com, linked directly
by Koen), whose DESCRIPTION field carries each talk's speaker(s),
abstract, and bio inline (matching the ESUG 2017/2018 calendars).
Light copy-edits only (obvious typos fixed, per-field labels like
"First Name:"/"Last Name:"/"Email:"/"Title:"/"Type:" removed, a
stray "Add Comment" calendar-UI artifact and one speaker's trailing
email-signature block dropped). 'Pharo Update' had no DESCRIPTION at
all; 'Pillar: one language for all supports' had an abstract but no
speaker/bio -- see program-2016.js's header comment for why both keep
their `talkId` but no `speaker`.
- `videoId`/`presentationUrl`: unlike ESUG 2017-2019, ESUG 2016 has a
real slide-and-video archive at https://archive.esug.org/ESUG2016/
(day folders 01-Monday..05-Friday, each with a further
"<time> <topic>" subfolder per session). Each subfolder's
Info.txt/Infos.txt names the session's SlideShare deck, PDF filename,
and YouTube link directly, which is what `presentationUrl` (the PDF,
linked via archive.esug.org rather than SlideShare) and `videoId` are
sourced from -- no title-matching against a YouTube playlist was
needed, unlike every other archived year. A handful of talks were
demos or otherwise had no slide deck (only a Prezi export, or a
"DEMO-NoSlides.txt" placeholder) and so have no `presentationUrl`;
a handful of others (mostly Wed 24 and Fri 26 morning sessions) have
no `videoId` because the session folder held no video file and no
Info.txt YouTube link either.
- '101-duca-welcome' (Welcome) is the exception: its calendar entry has
no DESCRIPTION, so its `videoId` and speaker came directly from Koen
rather than from the calendar or an Info.txt file; its `presentationUrl`
still points at the matching PDF in the slide archive.

Presenter names come from the schedule (app/data/program-2016.js) rather
than being duplicated here.

Each paragraph is an array of "runs" -- plain text segments, matching
the shape used by the other talks-YYYY.js files.
```

## 2015

### program-2015.js

```
Schedule from ESUG 2015, shown on the ESUG 2015 Archive's Conference
Program page. Source: the conference's public Google Calendar (Main
Track .ics feed, calendar id
qajq51tk7t22h6u87dp01b6ncc@group.calendar.google.com, linked directly by
Koen) -- ESUG 2015 predates the agenda-page format used from 2022
onward, same as ESUG 2016-2019. Most calendar entries carry the talk's
full title/abstract/bio directly in the DESCRIPTION field, so that is
the primary source for app/data/talks-2015.js too (see its header
comment).

Excluded from the main program, matching how every other archived year
excludes its equivalents: Registration (Mon 13), IWST (Tue 14 and Wed
15), and Camp Roassal/CampSmalltalk (Sun 12 July, the day before the
conference proper).

The calendar's own DTSTART/DTEND times don't match the archive's slide
folder names (e.g. the archive names a "1030-1100 Gemstone" folder for
a session the calendar schedules 11:00-12:00) -- the calendar times were
used throughout since they are internally consistent (no two sessions
overlap) once converted from UTC to Europe/Paris (UTC+2 in July), while
the archive's own folder-name times aren't. The archive was still used
as one of two sources for `presentationUrl`/`videoId` (see
talks-2015.js), just matched to a session by title rather than by its
folder's day/time.

Sessions without a `speaker` are breaks/social slots, rendered
differently in the UI (see app/components/program-schedule.gjs). Talk
ids only need to be unique within a year's own program.js/talks.js
pair -- `app/routes/talk.js` merges every year's talks into one flat
object keyed by id, so an id reused across two years silently
overwrites one with the other. 'Welcome' is Stéphane Ducasse for
several archived years, so the plain '101-duca-welcome' scheme used by
program-2016.js/program-2025.js would collide here -- this year's
Welcome is disambiguated as `101-duca-welcome-2015`.
Thu 16 July ran two parallel tracks for its afternoon session (a
90-minute PetitParser tutorial in Track A opposite three back-to-back
half-hour talks in Track B, then two more half-hour talks in parallel
at 16:00) -- since the shared `ProgramSchedule` component has no
track-column support, parallel sessions are listed sequentially with
'(Track A)' / '(Track B)' appended to the subject.

One calendar entry (Thu 16, 9:15am) is titled 'Garage RDBMS' but its
DESCRIPTION carries the title/abstract of a different talk ('The Pharo
Evolution' / DBXTalk relational persistence) under Esteban Lorenzano's
name -- reproduced here as-is (the calendar's own inconsistency, not
fixed) since the SUMMARY is what was actually printed on the schedule.
```

### talks-2015.js

```
Talk titles, abstracts, and speaker bios for the ESUG 2015 Archive's
Conference Program page.

ESUG 2015 predates the archive.esug.org agenda-page organization used
from 2022 onward, so this data was assembled the same way as ESUG
2016-2018:

- title/abstractParagraphs/bioParagraphs: sourced directly from the
conference's public Google Calendar (Main Track .ics feed, calendar id
qajq51tk7t22h6u87dp01b6ncc@group.calendar.google.com, linked directly
by Koen), whose DESCRIPTION field carries each talk's speaker(s),
abstract, and bio inline. Light copy-edits only (obvious typos fixed,
per-field labels like "First Name:"/"Last Name:"/"Email:"/"Title:"/
"Type:" removed, a stray unrelated sentence about veganism dropped
from the end of Leandro Caniglia's bio, trademark symbols dropped).
'Welcome' and 'Smalltalk/X: Test Automation' had no DESCRIPTION at all
-- see program-2015.js's header comment and below for how their
speakers were confirmed instead.
- `videoId`: matched from the conference's YouTube playlist
(youtube.com/playlist?list=PLJ5nSnWzQXi9rnk77bTf-juPt5I6-ered, 81
entries) by title, since most sessions were split across 2-3 videos
there -- the first part is used throughout. 'Welcome''s speaker
(Stéphane Ducasse) and 'Smalltalk/X: Test Automation''s speaker (Claus
Gittinger) were both read directly off their video's own title/
description, since neither has a calendar DESCRIPTION.
- `presentationUrl`: ESUG 2015 *does* have a real slide archive at
https://archive.esug.org/ESUG2015/ (day folders, each with a further
"<time> <topic>" subfolder per session, same layout as ESUG 2016),
but only 14 of the 33 catalogued talks have a subfolder there at all
(archive.esug.org/ESUG2015/MISSING.txt lists several more as known-
missing recordings/slides) -- matched to a talk by title, not by the
subfolder's day/time (see program-2015.js's header comment for why).

Presenter names come from the schedule (app/data/program-2015.js)
rather than being duplicated here.

Each paragraph is an array of "runs" -- plain text segments, matching
the shape used by the other talks-YYYY.js files (no inline links were
carried over from the source calendar text for this year).
```

## Awards and IWST 2015-2019

Added on 2026-12-03 to the year files built from the Google Calendar and YouTube (see each year above), in the same
shape as the years before 2015. The builder script is not part of the app. Every link was checked on 2026-12-03; dead
ones are left out, as are YouTube videos that are now private or removed.

### Awards

- **2015-2017:** winners from the Pier export's `/Conferences/<year>/Innovation-Technology-Awards` page, nominees from its
  `Submissions` page (alphabetical, as the page lists them; 2017's is `/Conferences/2017/Submissions`).
- **2018:** the esug.org page `2018-Conference/awardsSubmissions2018.html`, from its Pillar source in
  https://github.com/ESUG/esug.github.io (branch `source`). The winners were marked with medal images on 13 September
  2018 (commit 89a1a6ee60): Iceberg gold, Caffeine silver, PhaROS bronze. The image files were never added, so the live
  page no longer shows who won.
- **2019:** the esug.org page `2019-Conference/awardsSubmissions.html` (Pillar source as above), whose first three entries
  are marked 1st, 2nd and 3rd. It gives only the submitters' names.

As in other years, the submitter line joins the submitter, other developers, affiliation and country; "Download url" and
"Demo url" become Download and Demo links. A few free-form fields were rewritten by hand into one line (footnote markers,
an email address, a URL and sentences removed, missing commas added).

### IWST

Each paper has a talk page (see DECISIONS.md, 2026-12-03), with the paper, slides, SlideShare deck and video where they
exist; IWST papers are not in the Presentation Archive search. Talk ids start with `iwst-`, then the main conference's
day number and the paper's number on that day, the first author's surname and the title, as for other talks. A talk
page shows the date of its IWST day and the time of its session. Session times are local times.

- **2015:** two sessions on Tue 14 and Wed 15 (14:00-15:45), from the IWST entries of the conference's Google Calendar
  (see 2015 above). Paper order, slide, SlideShare and video links from
  https://archive.esug.org/ESUG2015/IWST/Infos.txt; the "Linked Weak Reference Arrays" talk is in the Telescope video,
  whose title names both. Papers: the PDFs in https://archive.esug.org/ESUG2015/IWST/Papers/, matched by their title
  pages. Authors from dblp (https://dblp.org/db/conf/iwst/iwst2015.html). Proceedings: https://doi.org/10.1145/2811237.
- **2016:** the Pier page `/Conferences/2016/IWST-Program`, with videos and SlideShare decks from the `00-Infos.txt`
  files in https://archive.esug.org/ESUG2016/IWST/ and slides from its day folders (ViennaTalk's are only a zip file, so
  they are not linked). The paper PDFs the Pier page links are gone, so papers link to their ACM DOIs from dblp. The
  sessions have no names, so they are numbered. Proceedings: https://doi.org/10.1145/2991041.
- **2017:** the IWST 2017 Google Calendar embedded in the Pier page `/Conferences/2017/IWST-Program` (calendar id
  `27d319l2fgnkqiu3l5uogdlc9g`, read through its public .ics feed), with session names and chairs. Slides from the
  Tue 5 and Thu 7 folders of https://archive.esug.org/ESUG2017/; papers link to their ACM DOIs from dblp, where two are
  published under another title ("Accurate VM Profiler for the Cog VM" as "A detailed VM profiler for the Cog VM",
  "Verified Linear Smalltalk" as "Programming a Smalltalk VM in Coq"). Two papers are not in dblp. Proceedings:
  https://doi.org/10.1145/3139903. The ESUG 2017 to 2019 YouTube playlists have no IWST talks.
- **2018:** the IWST Google Calendar linked from the 2018 and 2019 esug.org conference pages (calendar id
  `1e715enbd1ni8ugls0ui9jv4jo`); session chairs' initials are written out. archive.esug.org has no IWST 2018 slides, and
  dblp has no IWST 2018 proceedings.
- **2019:** session times from the same calendar, authors from the accepted-papers list on the esug.org page
  `2019-Conference/cfpIWST2019.html`, slides from https://archive.esug.org/ESUG2019/IWST/. That list leaves out
  "Generating UML Models with Inferred Types from Pharo Code"; its authors come from its title slide. The papers' zip
  file is on esug.org, so it is not linked.

The IWST best paper awards are not shown: the 2019 page lists Inspecting Block Closures (1st), Illicium (2nd) and GildaVM
(3rd), and a University of Chile news item names "Experience in Bridging Keras for Python with Pharo" the 2018 winner.

## 2011

Built from the esug.org Pier export (`esug-pier-export-withFiles`, extracted from `esug.image`), not from a
`program-YYYY.js` / `talks-YYYY.js` pair. The builder script and its inputs are not part of the app.

### Program

The final printed schedule, `2011Schedule11.pdf` (the Pier file `/Conferences/2011/PDF-Schedule`), gives each
session's day, time and room. Odd start times (09:37, 14:07, 14:37, 16:22, ...) come from the iCal file
https://archive.esug.org/ESUG2011/Program/ESUG2011.ics where its slots match the PDF. The iCal file is an earlier
draft (created 30 July 2011): several Wednesday to Friday talks are in different slots there than in the PDF, and
the PDF matches the wiki's own talk list (`/Conferences/2011/Schedule-And-Talks`), so the PDF wins.

Rooms A and B ran in parallel for most afternoons. As in 2015 and 2018-2019, parallel sessions are listed one after
the other with "(Track A)" / "(Track B)" after the subject. Igor Stasenko's "Compiling your own VM" hands-on ran in
room A all Monday afternoon, in two parts. Camp Smalltalk (Sat 20 and Sun 21 August) is left out, as in other years.

Speaker names follow the schedule, with full names from the talk pages. RedLine Smalltalk was submitted by Sean
Allen, who could not attend; James Ladd gave the talk.

### Talks

Abstracts and bios come from the talk pages under `/Conferences/2011/Schedule-And-Talks/`, converted from Pier wiki
markup to runs. Internal wiki links become plain text, and links that no longer resolve (checked 2026-11-27) become
plain text too. The Welcome and "Things I Wish I Knew About GemStone" have no page; their slide and video links come
from the Schedule-And-Talks page itself.

`presentationUrl` points at https://archive.esug.org/ESUG2011/Slides/ (the old `esug.org/data/ESUG2011/` links,
rewritten). Two wiki links were wrong: "MarkAndCompact" (Wednesday) and "Now that I have a GC in Smalltalk" (Friday)
both pointed at Friday's or a nonexistent file, so each uses the PDF in its own day folder. The VA Smalltalk Update and
WebTools PDFs are in the archive but were never linked from the wiki. The archive's `MISSING.txt` confirms which talks
have no slides. Simulated Annealing's slides are only a zip file, so they are not linked.

`videoId` is the talk's YouTube video. For talks recorded in two or three parts, it is part 1.

### IWST 2011

`iwstProgram` follows the workshop's own program (https://archive.esug.org/ESUG2011/IWST/Program_V1.pdf, marked
preliminary), with authors from the table of contents of the proceedings
(https://archive.esug.org/ESUG2011/IWST/Proceedings.pdf). Times are worked out from the program's slot lengths. Each
talk links to its slides in https://archive.esug.org/ESUG2011/IWST/PRESENTATIONS/ where one exists. The main
conference schedule does not list "Challenges to support automated random testing"; it is kept because it is in both
the workshop program and the proceedings.

### Awards

Winners from `/Conferences/2011/InnovationTechnologyAwards`, nominees from its `Submissions` page in submission order.
A few free-form "Other Developers" fields were rewritten by hand into one line. Download and demo links that no longer
resolve (checked 2026-11-27) are left out, which leaves most entries without links.

## Common notes for 1993-2014

All years before 2015 were built from the esug.org Pier export (`esug-pier-export-withFiles`, extracted from
`esug.image`), with these rules:

- Pier wiki markup becomes runs; internal wiki links become plain text (no links to esug.org, see DECISIONS.md).
- Old `esug.org/data/ESUGyyyy/...` links are rewritten to `https://archive.esug.org/ESUGyyyy/...`; slides found in an
  archive.esug.org day folder but not linked from the wiki are matched to their talk by file name.
- Every link was checked on 2026-11-27. Dead links inside abstracts and bios become plain text; dead slide, award and
  side-event links are left out.
- Parallel sessions get "(Track A)" / "(Track B)" after the subject. Breaks and talks without a known speaker are listed
  without a talk page.
- Talk ids are unique across all years; a clash gets the year appended (e.g. `101-duca-welcome-esug-presentation-2013`).
- Each year has its own AI-generated hero image, `/images/tiles/esugYYYY.jpg` (credited in CREDITS.md).
- 2001, 2002 and 2003 are not in the Pier export; see their own sections below.

## 2014

Program: the per-room day schedules on the Pier page /Conferences/2014/Conference-Schedule (PNG images, one per day).
The conference's Google Calendar is gone, but the descriptions of the ESUG 2014 YouTube videos
(https://www.youtube.com/playlist?list=PLJ5nSnWzQXi_6yyRLsMMBqG8YlwfhvB0X) are copies of its entries: speaker, time,
slides, abstract and bio come from there. The lecture theatre (LT1) is Track A, rooms FW11 and FW26 Track B. Two Friday
talks have no video and no named speaker; they are listed without a talk page. PDF slides: the session folders of
https://archive.esug.org/ESUG2014/. IWST 2014: the program table on /Conferences/2014/IWST14 (papers listed under their
session, no per-paper times), with videos from the IWST 2014 playlist.

## 2013

Program: the conference's Google Calendar, embedded in the Pier page /Conferences/2013/Conference-Schedule. Its .ics
feed returns 404, but the calendar's public embed view still shows every event; it was read on 2026-11-29. Times,
titles, speakers, abstracts and bios come from the calendar events. Submission-form labels (First Name, Title, Type,
Special remarks) are left out. The Eurydike entry carries Georg Heeg's bio under Roland Wagener's name, so that bio is
left out. The welcome talk's entry also has a bio of Johan Brichau as local organiser of "this 20th ESUG conference in
Ghent", copied from 2012; it is left out too. NativeBoost tutorial has no speaker in the calendar ("???"). Slides: https://archive.esug.org/ESUG2013/, one
folder per day. Videos: the ESUG 2013 YouTube playlist, plus the Eurydike video linked from its calendar entry. Talk
ids from the first, calendar-less build are kept. Awards: /Conferences/2013/Innovation-Technology-Awards and its
Submissions page.

## 2012

Program: https://archive.esug.org/ESUG2012/Schedule/esug2012Schedule.pdf, a print of the conference's Google Calendar
(titles and times only). Speakers come from Niall Ross's report on the conference. Three talks the report does not cover
(Practically Using Glorp, OOSCM, Saving and Retrieving Objects) are listed without a speaker. No abstracts survive. IWST
2012: https://archive.esug.org/ESUG2012/IWST/program_iwt_2012.pdf. Awards: /Conferences/2012/Innovation-Technology-Awards.

## 2010

Program: the timetable image 2010Schedule2.pdf (Pier /Conferences/2010/SchedulePDF); a few short Wednesday slots are read
from the grid and rounded to five minutes. Talks: /Conferences/2010/Talks and its child pages. IWST 2010: the workshop
page gives session times only, so its six papers are spread evenly over the two sessions. Awards: the three winners from
/Conferences/2010/Awards-results (its "Spreading Smalltalk Actions" and book awards are not shown), nominees from
InnovationTechnologyAwards/Submissions.

## 2009

Program: /Conferences/2009/Conference Schedule; talks: the pages under "Current List of Talks". Abbreviated speaker names
are expanded from the talk pages. IWST 2009: https://archive.esug.org/ESUG2009/IWST/IWSTProgram.pdf (two tracks, 20
minutes per paper). Awards: "Innovation Technology Awards/Winners and Nominations", ranked by votes; the first three won.

## 2008

Program: the day pages /Conferences/2008/Monday 25 ... Friday 29; talks: the pages they link to. Wednesday had a
tutorial running next to two parallel talks: the tutorial is Track C. Awards: "Winners and Nominations", ranked by score.

## 2007

Program and talks: the day pages /Conferences/2007/Program/Monday 27 ... Friday 31 (title, time, "By: name. bio",
abstract). The International Conference on Dynamic Languages (Monday afternoon) is one program slot and a side event.
Awards: "Winners and Nominations", ranked by votes.

## 2006

Program: the timetable on /Conferences/2006/Program_Presentations, which matches the printable program
https://archive.esug.org/ESUG2006/ESUG2006-ConferenceProgram.pdf (23 August 2006). Abstracts and bios come from that
PDF; the Monday research track papers are listed without talk pages. Slides: /Conferences/2006/Conference-Presentations.
Awards: /Conferences/2006/Innovation-Awards/Winners-and-Nominations (two entries tied for 6th place).

## 2005

Program: the timetable on /Conferences/2005/ESUG2005Program (Friday had a second, educators' track); talks: the pages
under ESUG2005Program/All-Talks. The Tuesday afternoon research track comes from Research-Conference/Program and
Accepted-Papers, with the paper abstracts. The winners page of the 2005 awards is not in the export, so there is no
awards section.

## 2004

Program: the printed booklet https://archive.esug.org/ESUG2004/Programmheft.pdf (the Pier page /Conferences/2004/Program
has the same timetable). Abstracts: /Conferences/2004/Program/Talks. Friday had a technical track next to a teachers' day.
There is no 2004 logo; the Past Conferences page shows a year tile.

## 2001-2003

The Pier export has no program for these years. They were built on 2026-12-02 from Wayback Machine
(https://web.archive.org/) captures, with the same rules as the other years before 2015. Slides come from
https://archive.esug.org/ESUG2001/, ESUG2002/ and ESUG2003/, and the reports from
https://archive.esug.org/ReportsFromNiallRoss/. Every link was checked on 2026-12-02.

### 2001

Ninth ESUG Smalltalk Summer School, University of Essen, 28-31 August 2001, with Camp Smalltalk (25-27 August), the 1st
Smalltalk Doctoral Symposium and the Squeak World Tour. Program: esug.org/summerschools/2001_Essen/programme-2001.html
(capture of 2001-10-20). Track 1 is Track A, Track 2 Track B. No abstracts were published, so the talk pages have only a
title. The "Essen Aftermath" page (aftermath-2001.html) lists the slides that are now on archive.esug.org/ESUG2001/.
Peter van Rooijen's Flash demos (presentations/EnsuDemo/) are not linked.

### 2002

Tenth conference, Douai, 27-30 August 2002, with Camp Smalltalk (24-26 August). Program, abstracts and the invited
speakers' bios: esug.org/summerschools/2002_Douai/program.htm (capture of 2002-10-20; the April capture is a
placeholder). An "Audience" note becomes the abstract's last paragraph. Tuesday afternoon's Track B was the Open Source
Day. Slides are matched to talks by file name; `ESUG2002.pdf` is Ernest Micklei's Terminal Widgets talk. Not linked,
because they cannot be matched to a talk: `webservices.pdf`, `Lecture.pdf` and `xplegacy.pdf` (Niall Ross, Smalltalk
Solutions 2002).

### 2003

11th conference, Hotel Golf, Bled, 25-29 August 2003. Program and abstracts: the conference site
https://esug2003.esug.org/program.htm, read from its copy on the conference wiki
(wiki.eranova.si/esug/EDIT/Program+Schedule, capture of 2005-02-10), which has the same timetable and text. The academic
track (Monday afternoon, listed as Track B) comes from esug2003.esug.org/academic.htm. Its papers are linked in the Side
Events section through their Wayback Machine copies. Ian Piumarta's title comes from the wiki's "Talk Notes And Slides"
page, which also shows that `Bled.ppt` is Georg Heeg's .NET talk. The slides are in per-day folders on archive.esug.org,
which do not always match the published timetable (OmniBase is in the Friday folder, Classboxes in Wednesday's). The
timetable is kept as published. Not linked: `SqueakEsug2003.pdf` and `UMLX.ppt`, which match no scheduled talk.

## 1993-2000

The summer schools, from /Conferences/<year> and its program page. 1993-1995 list a morning and an afternoon session per
day, so those words are the times. From 1996 the program pages give times, and descriptions further down the page
(linked by #anchors) become the abstracts and bios; for 2000 the descriptions are separate child pages that start with
the speaker's bio. A few slides from https://archive.esug.org/ESUG1995/, ESUG1996/, ESUG1997/, ESUG1999/ and ESUG2000/ are linked;
the 1996 ApplFLab tutorial also links its exercises (exercisesUrl).
The 1999 Numerical Methods abstract's dead download links point to the slides and code listings in
https://archive.esug.org/ESUG1999/NumericalMethods/. Niall Ross's reports on 1999 and 2000 are linked. There are no
logos for these years.
