import { module, test } from 'qunit';
import { setupTest } from 'esug-2027-app/tests/helpers';
import { findScheduledTalk } from 'esug-2027-app/data/presentations';

module('Unit | Service | archive', function (hooks) {
  setupTest(hooks);

  hooks.beforeEach(function () {
    this.archive = this.owner.lookup('service:archive');
  });

  test('every bundled year summary matches its year data', async function (assert) {
    const entries = await this.archive.loadAll();

    assert.strictEqual(entries.length, this.archive.summaries.length);

    this.archive.summaries.forEach((summary, index) => {
      const entry = entries[index];
      // logoImage is left out for conferences without a logo (2004 and the
      // 1990s summer schools).
      const fields = {
        year: entry.year,
        city: entry.city,
        country: entry.country,
        heroImage: entry.heroImage,
        logoImage: entry.logoImage,
      };
      if (fields.logoImage === undefined) {
        delete fields.logoImage;
      }
      assert.deepEqual(fields, summary, `ESUG ${summary.year}`);
    });
  });

  test('it loads a year once', async function (assert) {
    const first = this.archive.loadYear(2023);
    const second = this.archive.loadYear(2023);

    assert.strictEqual(first, second);

    const entry = await first;
    assert.strictEqual(entry.year, 2023);
    assert.ok(entry.program.length > 0);
  });

  test('it resolves to null for a year without an archive', async function (assert) {
    // There was no ESUG conference in 2020.
    assert.strictEqual(await this.archive.loadYear(2020), null);
  });

  test('it finds the year of a talk', async function (assert) {
    const entry = await this.archive.findTalkYear('407-dhon-do-you-know-your-browser');

    assert.strictEqual(entry.year, 2023);
    assert.strictEqual(await this.archive.findTalkYear('no-such-talk'), null);
  });

  test('it schedules an IWST paper and includes it in the presentations index', async function (assert) {
    const talkId = 'iwst-201-kurs-optimizing-parser-combinators';
    const entry = await this.archive.findTalkYear(talkId);

    assert.strictEqual(entry.year, 2016);
    assert.deepEqual(findScheduledTalk(entry, talkId), {
      talkId,
      title: 'Optimizing Parser Combinators',
      sortKey: 'Optimizing Parser Combinators',
      speaker: 'Jan Kurš, Jan Vraný, Mohammad Ghafari, Mircea Lungu, Oscar Nierstrasz',
      year: 2016,
      date: 'Tue, 23 Aug 2016',
      time: '11:00 – 12:30',
      isIwst: true,
    });

    const presentations = await this.archive.presentations();
    assert.ok(presentations.some((presentation) => presentation.talkId === talkId));
  });

  test('it lists an IWST paper without a talk page or a date', async function (assert) {
    const presentations = await this.archive.presentations();
    const paper = presentations.find(({ title }) => title === 'Reviving Smalltalk-78');

    assert.deepEqual(paper, {
      talkId: undefined,
      title: 'Reviving Smalltalk-78',
      sortKey: 'Reviving Smalltalk78',
      speaker: 'Dan Ingalls, Bert Freudenberg, Ted Kaehler, Yoshiki Ohshima, Alan Kay',
      year: 2014,
      date: undefined,
      time: '11:00 – 12:30',
      isIwst: true,
    });
  });

  test('it builds the presentations index across every year', async function (assert) {
    const presentations = await this.archive.presentations();
    const years = new Set(presentations.map(({ year }) => year));

    assert.strictEqual(years.size, this.archive.summaries.length);
    assert.ok(presentations.some(({ talkId }) => talkId === '407-dhon-do-you-know-your-browser'));
  });
});
