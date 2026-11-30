import { module, test } from 'qunit';
import { visit } from '@ember/test-helpers';
import { setupApplicationTest } from 'esug-2027-app/tests/helpers';
import { homeTile, setToday } from 'esug-2027-app/tests/helpers/clock';

const APPLY_BUTTON = '.award-submission .registration-button';
const REGISTER_BUTTON = '.registration-tiers .registration-button';

function volunteersTile() {
  return homeTile('Call for Student Volunteers');
}

module('Acceptance | student volunteers', function (hooks) {
  setupApplicationTest(hooks);

  module('before 15 April 2027', function (hooks) {
    hooks.beforeEach(function () {
      setToday(this.owner, new Date(2027, 3, 14, 23, 59, 59, 999));
    });

    test('the page says applications are not open and both buttons are disabled', async function (assert) {
      await visit('/student-volunteers');

      assert.dom('.page-notice').hasText('Applications are not open yet.');
      assert.dom(APPLY_BUTTON).hasText('Apply as a volunteer');
      assert.dom(APPLY_BUTTON).hasAttribute('aria-disabled', 'true');
      assert.dom(REGISTER_BUTTON).hasText('Register now');
      assert.dom(REGISTER_BUTTON).hasAttribute('aria-disabled', 'true');
      assert.dom(REGISTER_BUTTON).doesNotHaveAttribute('href');
    });

    test('the tile is active and says when applications open', async function (assert) {
      await visit('/');

      assert.dom(volunteersTile()).hasClass('home-tile-active');
      assert.dom('.home-tile-date', volunteersTile()).hasText('Application opens on 15 April 2027');
      assert.dom('.home-tile-badge', volunteersTile()).doesNotExist();
    });
  });

  module('from 15 April 2027 (applications are open)', function () {
    test('the page has both buttons enabled and no notice', async function (assert) {
      setToday(this.owner, new Date(2027, 3, 15, 0, 0, 0, 0));
      await visit('/student-volunteers');

      assert.dom('.page-notice').doesNotExist();
      assert.dom(APPLY_BUTTON).hasText('Apply as a volunteer');
      assert.dom(APPLY_BUTTON).doesNotHaveAttribute('aria-disabled');
      assert.dom(REGISTER_BUTTON).doesNotHaveAttribute('aria-disabled');
      assert.dom(REGISTER_BUTTON).hasAttribute('href', 'https://registration.esug.org/ESUG');
    });

    test('the Apply button is still there on 15 May 2027', async function (assert) {
      setToday(this.owner, new Date(2027, 4, 15, 23, 59, 59, 999));
      await visit('/student-volunteers');

      assert.dom('.page-notice').doesNotExist();
      assert.dom(APPLY_BUTTON).exists();
      assert.dom(APPLY_BUTTON).doesNotHaveAttribute('aria-disabled');
    });

    test('the tile shows the application deadline from 15 April through 15 May 2027', async function (assert) {
      setToday(this.owner, new Date(2027, 3, 15, 0, 0, 0, 0));
      await visit('/');
      assert.dom('.home-tile-date', volunteersTile()).hasText('Application deadline: 15 May 2027');
    });

    test('the tile still shows the application deadline on 15 May 2027', async function (assert) {
      setToday(this.owner, new Date(2027, 4, 15, 23, 59, 59, 999));
      await visit('/');
      assert.dom('.home-tile-date', volunteersTile()).hasText('Application deadline: 15 May 2027');
    });
  });

  module('from 16 May 2027 (applications are closed)', function (hooks) {
    hooks.beforeEach(function () {
      setToday(this.owner, new Date(2027, 4, 16, 0, 0, 0, 0));
    });

    test('the page says applications are closed and has no Apply button', async function (assert) {
      await visit('/student-volunteers');

      assert.dom('.page-notice').hasText('Applications are closed.');
      assert.dom(APPLY_BUTTON).doesNotExist();
    });

    test('accepted volunteers can still register', async function (assert) {
      await visit('/student-volunteers');

      assert.dom(REGISTER_BUTTON).hasAttribute('href', 'https://registration.esug.org/ESUG');
      assert.dom(REGISTER_BUTTON).doesNotHaveAttribute('aria-disabled');
    });

    test('the tile says applications are closed', async function (assert) {
      await visit('/');

      assert.dom(volunteersTile()).hasClass('home-tile-active');
      assert.dom('.home-tile-date', volunteersTile()).hasText('Applications are closed');
    });
  });
});
