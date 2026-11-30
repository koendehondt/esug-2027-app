import { module, test } from 'qunit';
import awardPhase from 'esug-2027-app/utils/award-phase';

module('Unit | Utility | award-phase', function () {
  test('submission is not open before 1 June 2027', function (assert) {
    assert.strictEqual(awardPhase(new Date(2026, 10, 30)), 'not-open');
    assert.strictEqual(awardPhase(new Date(2027, 4, 31, 23, 59, 59, 999)), 'not-open');
  });

  test('submission is open from 1 June through 2 July 2027', function (assert) {
    assert.strictEqual(awardPhase(new Date(2027, 5, 1, 0, 0, 0, 0)), 'open');
    assert.strictEqual(awardPhase(new Date(2027, 6, 2, 23, 59, 59, 999)), 'open');
  });

  test('submission is closed from 3 July 2027', function (assert) {
    assert.strictEqual(awardPhase(new Date(2027, 6, 3, 0, 0, 0, 0)), 'closed');
  });
});
