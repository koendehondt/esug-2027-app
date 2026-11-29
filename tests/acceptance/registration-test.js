import { module, test } from 'qunit';
import { findAll, visit } from '@ember/test-helpers';
import Service from '@ember/service';
import { setupApplicationTest } from 'esug-2027-app/tests/helpers';

const EARLY_TIER = '.registration-tier:nth-child(1)';
const LATE_TIER = '.registration-tier:nth-child(2)';

// Makes the app believe it is `date`.
function setToday(owner, date) {
  owner.register(
    'service:clock',
    class FakeClock extends Service {
      now() {
        return date;
      }
    },
  );
}

function registrationTile() {
  return findAll('.home-tile').find((tile) => tile.textContent.includes('Conference Registration'));
}

module('Acceptance | registration', function (hooks) {
  setupApplicationTest(hooks);

  module('before 1 March 2027', function (hooks) {
    hooks.beforeEach(function () {
      setToday(this.owner, new Date(2027, 1, 28, 23, 59, 59, 999));
    });

    test('the page says registration is not open and the button is disabled', async function (assert) {
      await visit('/registration');

      assert.dom('.page-notice').hasText('Registration is not open yet.');
      assert.dom(`${EARLY_TIER} .registration-button`).hasText('Register now');
      assert.dom(`${EARLY_TIER} .registration-button`).hasAttribute('aria-disabled', 'true');
      assert.dom(`${EARLY_TIER} .registration-button`).doesNotHaveAttribute('href');
      assert.dom(`${LATE_TIER} .registration-button`).doesNotExist();
    });

    test('the tile is active and says when early registration opens', async function (assert) {
      await visit('/');

      assert.dom(registrationTile()).hasClass('home-tile-active');
      assert.dom('.home-tile-date', registrationTile()).hasText('Early registration opens on 1 March 2027');
      assert.dom('.home-tile-badge', registrationTile()).doesNotExist();
    });
  });

  module('from 1 March 2027 (early registration)', function () {
    test('the page has an enabled button in the Early registration box', async function (assert) {
      setToday(this.owner, new Date(2027, 2, 1, 0, 0, 0, 0));
      await visit('/registration');

      assert.dom('.page-notice').doesNotExist();
      assert.dom(`${EARLY_TIER} .registration-button`).hasText('Register now');
      assert.dom(`${EARLY_TIER} .registration-button`).doesNotHaveAttribute('aria-disabled');
      assert.dom(`${EARLY_TIER} .registration-button`).hasAttribute('href', 'https://registration.esug.org/ESUG');
      assert.dom(`${LATE_TIER} .registration-button`).doesNotExist();
    });

    test('the button is still in the Early registration box on 1 April 2027', async function (assert) {
      setToday(this.owner, new Date(2027, 3, 1, 23, 59, 59, 999));
      await visit('/registration');

      assert.dom(`${EARLY_TIER} .registration-button`).hasAttribute('href');
      assert.dom(`${LATE_TIER} .registration-button`).doesNotExist();
    });

    test("the tile's date line says early registration is open", async function (assert) {
      setToday(this.owner, new Date(2027, 2, 1, 0, 0, 0, 0));
      await visit('/');

      assert.dom(registrationTile()).hasClass('home-tile-active');
      assert.dom('.home-tile-date', registrationTile()).hasText('Early registration is open until 1 April 2027');
      assert.dom('.home-tile-badge', registrationTile()).doesNotExist();
    });
  });

  module('from 2 April 2027 (late registration)', function () {
    test('the button moves to the Late registration box', async function (assert) {
      setToday(this.owner, new Date(2027, 3, 2, 0, 0, 0, 0));
      await visit('/registration');

      assert.dom('.page-notice').doesNotExist();
      assert.dom(`${EARLY_TIER} .registration-button`).doesNotExist();
      assert.dom(`${LATE_TIER} .registration-button`).hasText('Register now');
      assert.dom(`${LATE_TIER} .registration-button`).hasAttribute('href', 'https://registration.esug.org/ESUG');
    });

    test('the button stays until the last conference day, 9 July 2027', async function (assert) {
      setToday(this.owner, new Date(2027, 6, 9, 23, 59, 59, 999));
      await visit('/registration');

      assert.dom('.page-notice').doesNotExist();
      assert.dom(`${LATE_TIER} .registration-button`).hasAttribute('href');
    });

    test("the tile's date line says late registration is open", async function (assert) {
      setToday(this.owner, new Date(2027, 3, 2, 0, 0, 0, 0));
      await visit('/');

      assert.dom(registrationTile()).hasClass('home-tile-active');
      assert.dom('.home-tile-date', registrationTile()).hasText('Late registration is open');
      assert.dom('.home-tile-badge', registrationTile()).doesNotExist();
    });
  });

  module('from 10 July 2027 (the conference is over)', function (hooks) {
    hooks.beforeEach(function () {
      setToday(this.owner, new Date(2027, 6, 10, 0, 0, 0, 0));
    });

    test('the page says registration is closed and has no button', async function (assert) {
      await visit('/registration');

      assert.dom('.page-notice').hasText('Registration is closed.');
      assert.dom('.registration-button').doesNotExist();
    });

    test("the tile's date line says registration is closed", async function (assert) {
      await visit('/');

      assert.dom(registrationTile()).hasClass('home-tile-active');
      assert.dom('.home-tile-date', registrationTile()).hasText('Registration is closed');
      assert.dom('.home-tile-badge', registrationTile()).doesNotExist();
    });
  });
});
