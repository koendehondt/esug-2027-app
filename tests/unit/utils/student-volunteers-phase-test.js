import { module, test } from 'qunit';
import studentVolunteersPhase from 'esug-2027-app/utils/student-volunteers-phase';

module('Unit | Utility | student-volunteers-phase', function () {
  test('applications are not open before 15 April 2027', function (assert) {
    assert.strictEqual(studentVolunteersPhase(new Date(2026, 10, 30)), 'not-open');
    assert.strictEqual(studentVolunteersPhase(new Date(2027, 3, 14, 23, 59, 59, 999)), 'not-open');
  });

  test('applications are open from 15 April through 15 May 2027', function (assert) {
    assert.strictEqual(studentVolunteersPhase(new Date(2027, 3, 15, 0, 0, 0, 0)), 'open');
    assert.strictEqual(studentVolunteersPhase(new Date(2027, 4, 15, 23, 59, 59, 999)), 'open');
  });

  test('applications are closed from 16 May 2027', function (assert) {
    assert.strictEqual(studentVolunteersPhase(new Date(2027, 4, 16, 0, 0, 0, 0)), 'closed');
  });
});
