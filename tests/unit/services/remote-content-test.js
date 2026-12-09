import { module, test } from 'qunit';
import { setupTest } from 'esug-2027-app/tests/helpers';
import program2027Preview from 'esug-2027-app/data/program-2027-preview';

module('Unit | Service | remote-content', function (hooks) {
  setupTest(hooks);

  // Makes the website answer every request with `result`: a function
  // returning the response's content, or throwing for a failed request.
  function stubWebsite(owner, result) {
    const store = owner.lookup('service:store');
    store.requestManager.request = async () => ({ content: result() });
    return owner.lookup('service:remote-content');
  }

  const remoteDays = [{ id: 'day-1', label: 'Tue 6', sessions: [{ time: '9:00 – 9:30', subject: 'Remote talk' }] }];

  test('it shows the bundled program before the website has answered', function (assert) {
    const remoteContent = this.owner.lookup('service:remote-content');

    assert.strictEqual(remoteContent.program2027, program2027Preview);
    assert.false(remoteContent.program2027IsRemote);
  });

  test("it shows the website's program once it is read", async function (assert) {
    const remoteContent = stubWebsite(this.owner, () => ({ days: remoteDays }));

    await remoteContent.refreshProgram2027();

    assert.deepEqual(remoteContent.program2027, remoteDays);
    assert.true(remoteContent.program2027IsRemote);
  });

  test('it keeps the bundled program when the website cannot be reached', async function (assert) {
    const remoteContent = stubWebsite(this.owner, () => {
      throw new TypeError('Failed to fetch');
    });

    await remoteContent.refreshProgram2027();

    assert.strictEqual(remoteContent.program2027, program2027Preview);
    assert.false(remoteContent.program2027IsRemote);
  });

  test("it keeps the bundled program when the website's copy is not a program", async function (assert) {
    const remoteContent = stubWebsite(this.owner, () => ({ days: [{ label: 'Tue 6' }] }));

    await remoteContent.refreshProgram2027();

    assert.strictEqual(remoteContent.program2027, program2027Preview);
    assert.false(remoteContent.program2027IsRemote);
  });
});
