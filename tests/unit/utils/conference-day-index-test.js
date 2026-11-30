import { module, test } from 'qunit';
import conferenceDayIndex from 'esug-2027-app/utils/conference-day-index';

module('Unit | Utility | conference-day-index', function () {
  test('it is null before the conference', function (assert) {
    assert.strictEqual(conferenceDayIndex(new Date(2027, 6, 5, 23, 59, 59, 999)), null);
  });

  test('it counts the conference days from 0', function (assert) {
    assert.strictEqual(conferenceDayIndex(new Date(2027, 6, 6, 0, 0, 0, 0)), 0);
    assert.strictEqual(conferenceDayIndex(new Date(2027, 6, 6, 23, 59, 59, 999)), 0);
    assert.strictEqual(conferenceDayIndex(new Date(2027, 6, 7, 0, 0, 0, 0)), 1);
    assert.strictEqual(conferenceDayIndex(new Date(2027, 6, 8, 12, 0)), 2);
    assert.strictEqual(conferenceDayIndex(new Date(2027, 6, 9, 23, 59, 59, 999)), 3);
  });

  test('it is null after the conference', function (assert) {
    assert.strictEqual(conferenceDayIndex(new Date(2027, 6, 10, 0, 0, 0, 0)), null);
  });
});
