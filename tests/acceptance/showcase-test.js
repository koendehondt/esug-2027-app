import { module, test } from 'qunit';
import { visit } from '@ember/test-helpers';
import { setupApplicationTest } from 'esug-2027-app/tests/helpers';
import { homeTile, setToday } from 'esug-2027-app/tests/helpers/clock';

const DEMO_BUTTON = '.award-submission .registration-button';

function showcaseTile() {
  return homeTile('Show Us Your Project');
}

module('Acceptance | showcase', function (hooks) {
  setupApplicationTest(hooks);

  module('before 1 June 2027', function (hooks) {
    hooks.beforeEach(function () {
      setToday(this.owner, new Date(2027, 4, 31, 23, 59, 59, 999));
    });

    test('the page says registration is not open and the button is disabled', async function (assert) {
      await visit('/showcase');

      assert.dom('.page-notice').hasText('Registration is not open yet.');
      assert.dom(DEMO_BUTTON).hasText('Register your demo');
      assert.dom(DEMO_BUTTON).hasAttribute('aria-disabled', 'true');
    });

    test('the tile is active and says when submission opens', async function (assert) {
      await visit('/');

      assert.dom(showcaseTile()).hasClass('home-tile-active');
      assert.dom('.home-tile-date', showcaseTile()).hasText('Submission open on 1 June 2027');
      assert.dom('.home-tile-badge', showcaseTile()).doesNotExist();
    });
  });

  module('from 1 June 2027 (registration is open)', function () {
    test('the page has an enabled button and no notice', async function (assert) {
      setToday(this.owner, new Date(2027, 5, 1, 0, 0, 0, 0));
      await visit('/showcase');

      assert.dom('.page-notice').doesNotExist();
      assert.dom(DEMO_BUTTON).hasText('Register your demo');
      assert.dom(DEMO_BUTTON).doesNotHaveAttribute('aria-disabled');
    });

    test('the button is still enabled on 2 July 2027', async function (assert) {
      setToday(this.owner, new Date(2027, 6, 2, 23, 59, 59, 999));
      await visit('/showcase');

      assert.dom('.page-notice').doesNotExist();
      assert.dom(DEMO_BUTTON).exists();
      assert.dom(DEMO_BUTTON).doesNotHaveAttribute('aria-disabled');
    });

    test('the tile shows the submission deadline through 2 July 2027', async function (assert) {
      setToday(this.owner, new Date(2027, 6, 2, 23, 59, 59, 999));
      await visit('/');

      assert.dom('.home-tile-date', showcaseTile()).hasText('Submission deadline: 2 July 2027');
    });
  });

  module('from 3 July 2027 (registration is closed)', function (hooks) {
    hooks.beforeEach(function () {
      setToday(this.owner, new Date(2027, 6, 3, 0, 0, 0, 0));
    });

    test('the page says registration is closed and has no button', async function (assert) {
      await visit('/showcase');

      assert.dom('.page-notice').hasText('Registration is closed.');
      assert.dom(DEMO_BUTTON).doesNotExist();
    });

    test('the tile says submission is closed', async function (assert) {
      await visit('/');

      assert.dom(showcaseTile()).hasClass('home-tile-active');
      assert.dom('.home-tile-date', showcaseTile()).hasText('Submission is closed');
    });
  });
});
