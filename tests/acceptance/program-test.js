import { module, test } from 'qunit';
import { click, visit } from '@ember/test-helpers';
import { setupApplicationTest } from 'esug-2027-app/tests/helpers';
import { homeTile, setToday } from 'esug-2027-app/tests/helpers/clock';
import { stubWebsiteFile, stubWebsiteOffline } from 'esug-2027-app/tests/helpers/remote-content';

function programTile() {
  return homeTile('Conference Program');
}

module('Acceptance | program', function (hooks) {
  setupApplicationTest(hooks);

  // The bundled program, unless a test publishes one on the website.
  hooks.beforeEach(function () {
    stubWebsiteOffline(this.owner, 'program-2027.json');
  });

  test('before 1 June 2027 the tile is active and says the program is available in June', async function (assert) {
    setToday(this.owner, new Date(2027, 4, 31, 23, 59, 59, 999));
    await visit('/');

    assert.dom(programTile()).hasClass('home-tile-active');
    assert.dom('.home-tile-date', programTile()).hasText('Available in June');
    assert.dom('.home-tile-badge', programTile()).doesNotExist();
  });

  test('from 1 June 2027 the tile says the program is confirmed', async function (assert) {
    setToday(this.owner, new Date(2027, 5, 1, 0, 0, 0, 0));
    await visit('/');

    assert.dom(programTile()).hasClass('home-tile-active');
    assert.dom('.home-tile-date', programTile()).hasText('Program confirmed');
  });

  test('before 1 June 2027 the page says the program is not published yet', async function (assert) {
    setToday(this.owner, new Date(2027, 4, 31, 23, 59, 59, 999));
    await visit('/program');

    assert.dom('.page-notice').includesText('The full conference program is not published yet.');
  });

  test('from 1 June 2027 the page no longer says the program is not published yet', async function (assert) {
    setToday(this.owner, new Date(2027, 5, 1, 0, 0, 0, 0));
    await visit('/program');

    assert.dom('.page-notice').doesNotExist();
  });

  test("before 1 June 2027 the page shows the website's program without the notice", async function (assert) {
    stubWebsiteFile(this.owner, 'program-2027.json', () => ({
      days: [
        {
          id: 'day-1',
          label: 'Tue 6',
          sessions: [{ time: '9:00 – 9:30', subject: 'Remote talk', speaker: 'Someone' }],
        },
      ],
    }));
    setToday(this.owner, new Date(2027, 4, 31, 23, 59, 59, 999));
    await visit('/program');

    assert.dom('.page-notice').doesNotExist();
    assert.dom('.program-session-subject').hasText('Remote talk');
  });

  test('before 1 June 2027 the page shows the bundled program when the website is out of reach', async function (assert) {
    setToday(this.owner, new Date(2027, 4, 31, 23, 59, 59, 999));
    await visit('/program');

    assert.dom('.program-session-subject').hasText('To be announced');
  });

  module('day pills', function () {
    const ACTIVE_PILL = '.program-day-pill-active';

    test('before the conference the page opens on the first day', async function (assert) {
      setToday(this.owner, new Date(2027, 6, 5, 23, 59, 59, 999));
      await visit('/program');

      assert.dom(ACTIVE_PILL).hasText('Tue 6');
    });

    [
      [new Date(2027, 6, 6, 0, 0, 0, 0), 'Tue 6'],
      [new Date(2027, 6, 7, 9, 0), 'Wed 7'],
      [new Date(2027, 6, 8, 12, 0), 'Thu 8'],
      [new Date(2027, 6, 9, 23, 59, 59, 999), 'Fri 9'],
    ].forEach(([today, label]) => {
      test(`on ${today.toDateString()} the page opens on ${label}`, async function (assert) {
        setToday(this.owner, today);
        await visit('/program');

        assert.dom(ACTIVE_PILL).hasText(label);
      });
    });

    test('during the conference, reopening the page goes back to today', async function (assert) {
      setToday(this.owner, new Date(2027, 6, 7, 9, 0));
      await visit('/program');
      await click('.program-day-pill:nth-child(4)');
      assert.dom(ACTIVE_PILL).hasText('Fri 9');

      await visit('/');
      await visit('/program');

      assert.dom(ACTIVE_PILL).hasText('Wed 7');
    });

    test('coming back from a talk keeps the day the visitor picked', async function (assert) {
      setToday(this.owner, new Date(2027, 6, 7, 9, 0));
      await visit('/program');
      await click('.program-day-pill:nth-child(3)');

      await visit('/talk/407-dhon-do-you-know-your-browser');
      await visit('/program');

      assert.dom(ACTIVE_PILL).hasText('Thu 8');
    });

    test('after the conference the page does not pick a day', async function (assert) {
      setToday(this.owner, new Date(2027, 6, 10, 0, 0, 0, 0));
      await visit('/program');

      assert.dom(ACTIVE_PILL).hasText('Tue 6');
    });
  });
});
