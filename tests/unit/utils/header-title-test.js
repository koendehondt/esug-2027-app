import { module, test } from 'qunit';
import headerTitle from 'esug-2027-app/utils/header-title';

module('Unit | Utility | header-title', function () {
  test('it says "Get ready for" before the conference starts', function (assert) {
    assert.strictEqual(headerTitle(new Date(2026, 10, 29)), 'Get ready for');
    assert.strictEqual(
      headerTitle(new Date(2027, 6, 5, 23, 59, 59, 999)),
      'Get ready for',
      'the last moment of 5 July 2027',
    );
  });

  test('it changes to "Welcome to" on 6 July 2027', function (assert) {
    assert.strictEqual(headerTitle(new Date(2027, 6, 6, 0, 0, 0, 0)), 'Welcome to', 'the first moment of 6 July 2027');
    assert.strictEqual(headerTitle(new Date(2027, 6, 6, 9, 0)), 'Welcome to');
    assert.strictEqual(
      headerTitle(new Date(2027, 6, 9, 23, 59, 59, 999)),
      'Welcome to',
      'the last moment of 9 July 2027',
    );
  });

  test('it changes to "Thanks for joining" on 10 July 2027', function (assert) {
    assert.strictEqual(
      headerTitle(new Date(2027, 6, 10, 0, 0, 0, 0)),
      'Thanks for joining',
      'the first moment of 10 July 2027',
    );
    assert.strictEqual(headerTitle(new Date(2027, 11, 1)), 'Thanks for joining');
  });
});
