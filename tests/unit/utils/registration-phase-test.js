import { module, test } from 'qunit';
import registrationPhase from 'esug-2027-app/utils/registration-phase';

module('Unit | Utility | registration-phase', function () {
  test('it is not open before 1 March 2027', function (assert) {
    assert.strictEqual(registrationPhase(new Date(2026, 10, 29)), 'not-open');
    assert.strictEqual(registrationPhase(new Date(2027, 1, 28, 23, 59, 59, 999)), 'not-open');
  });

  test('early registration runs from 1 March through 1 April 2027', function (assert) {
    assert.strictEqual(registrationPhase(new Date(2027, 2, 1, 0, 0, 0, 0)), 'early');
    assert.strictEqual(registrationPhase(new Date(2027, 3, 1, 23, 59, 59, 999)), 'early');
  });

  test('late registration runs from 2 April through 9 July 2027', function (assert) {
    assert.strictEqual(registrationPhase(new Date(2027, 3, 2, 0, 0, 0, 0)), 'late');
    assert.strictEqual(registrationPhase(new Date(2027, 6, 9, 23, 59, 59, 999)), 'late');
  });

  test('registration is closed from 10 July 2027', function (assert) {
    assert.strictEqual(registrationPhase(new Date(2027, 6, 10, 0, 0, 0, 0)), 'closed');
  });
});
