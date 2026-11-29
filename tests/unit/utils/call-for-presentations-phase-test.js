import { module, test } from 'qunit';
import callForPresentationsPhase from 'esug-2027-app/utils/call-for-presentations-phase';

module('Unit | Utility | call-for-presentations-phase', function () {
  test('the call is not open before 1 February 2027', function (assert) {
    assert.strictEqual(callForPresentationsPhase(new Date(2026, 10, 29)), 'not-open');
    assert.strictEqual(callForPresentationsPhase(new Date(2027, 0, 31, 23, 59, 59, 999)), 'not-open');
  });

  test('the call is open from 1 February through 1 May 2027', function (assert) {
    assert.strictEqual(callForPresentationsPhase(new Date(2027, 1, 1, 0, 0, 0, 0)), 'open');
    assert.strictEqual(callForPresentationsPhase(new Date(2027, 4, 1, 23, 59, 59, 999)), 'open');
  });

  test('the call is closed from 2 May 2027', function (assert) {
    assert.strictEqual(callForPresentationsPhase(new Date(2027, 4, 2, 0, 0, 0, 0)), 'closed');
  });
});
