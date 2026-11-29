import { module, test } from 'qunit';
import { visit } from '@ember/test-helpers';
import { setupApplicationTest } from 'esug-2027-app/tests/helpers';
import { homeTile, setToday } from 'esug-2027-app/tests/helpers/clock';

function callForPresentationsTile() {
  return homeTile('Call for Presentations');
}

module('Acceptance | call for presentations', function (hooks) {
  setupApplicationTest(hooks);

  test('before 1 February 2027 the tile is active and says when the call opens', async function (assert) {
    setToday(this.owner, new Date(2027, 0, 31, 23, 59, 59, 999));
    await visit('/');

    assert.dom(callForPresentationsTile()).hasClass('home-tile-active');
    assert.dom('.home-tile-date', callForPresentationsTile()).hasText('Call opens on 1 February 2027');
    assert.dom('.home-tile-badge', callForPresentationsTile()).doesNotExist();
  });

  test('from 1 February 2027 the tile shows the submission deadline', async function (assert) {
    setToday(this.owner, new Date(2027, 1, 1, 0, 0, 0, 0));
    await visit('/');

    assert.dom('.home-tile-date', callForPresentationsTile()).hasText('Submission deadline: 1 May 2027');
  });

  test('the tile still shows the submission deadline on 1 May 2027', async function (assert) {
    setToday(this.owner, new Date(2027, 4, 1, 23, 59, 59, 999));
    await visit('/');

    assert.dom('.home-tile-date', callForPresentationsTile()).hasText('Submission deadline: 1 May 2027');
  });

  test('from 2 May 2027 the tile says submission is closed', async function (assert) {
    setToday(this.owner, new Date(2027, 4, 2, 0, 0, 0, 0));
    await visit('/');

    assert.dom(callForPresentationsTile()).hasClass('home-tile-active');
    assert.dom('.home-tile-date', callForPresentationsTile()).hasText('Submission is closed');
  });

  test('the page shows the deadline on 1 May 2027', async function (assert) {
    setToday(this.owner, new Date(2027, 4, 1, 23, 59, 59, 999));
    await visit('/call-for-presentations');

    assert.dom('.page-notice').includesText('Deadline: 1 May 2027.');
    assert.dom('.page-notice').includesText('Places are limited, so do not wait until the last minute to apply.');
  });

  test('from 2 May 2027 the page says submission is closed', async function (assert) {
    setToday(this.owner, new Date(2027, 4, 2, 0, 0, 0, 0));
    await visit('/call-for-presentations');

    assert.dom('.page-notice').exists({ count: 1 });
    assert.dom('.page-notice').hasText('Submission is closed.');
  });
});
