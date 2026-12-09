import Service, { service } from '@ember/service';
import { tracked } from '@glimmer/tracking';
import { Capacitor } from '@capacitor/core';
import { waitForPromise } from '@ember/test-waiters';
import config from 'esug-2027-app/config/environment';
import program2027Preview from '../data/program-2027-preview';

// Content that can change after the app is in the stores, such as the
// conference program, published at the end of May. Each item is read from
// the website's data folder (public/data/ in this repository, deployed with
// the site). Until a copy has been read -- or when the file isn't there, is
// not valid, or the device is offline -- the copy bundled in the app is
// shown.
//
// The web build reads its own origin's data folder. The native apps read the
// hosted website's, because their own copy of public/ is frozen at build time.
const BASE_URL = Capacitor.isNativePlatform()
  ? 'https://d1rvuwcoi81v4t.cloudfront.net/data/'
  : `${config.rootURL}data/`;

// A slow network shouldn't leave a request hanging; the bundled copy is
// already on screen.
const TIMEOUT_MS = 10000;

export default class RemoteContentService extends Service {
  @service store;

  // The ESUG 2027 conference program: public/data/program-2027.json, else
  // app/data/program-2027-preview.js. examples/data/program-2027.json is an
  // example of the file.
  @tracked program2027 = program2027Preview;

  // Whether program2027 came from the website rather than the app bundle.
  @tracked program2027IsRemote = false;

  #program2027Request = null;

  // Reads the latest program in the background; the page shows the current
  // one meanwhile and updates when it arrives. Called on every visit to the
  // Conference Program page, so an app left open for days still picks up
  // changes. A request already under way is reused.
  refreshProgram2027() {
    if (!this.#program2027Request) {
      this.#program2027Request = waitForPromise(
        this.#fetchJSON(`${BASE_URL}program-2027.json`)
          .then((data) => {
            if (isValidProgram(data?.days)) {
              this.program2027 = data.days;
              this.program2027IsRemote = true;
            }
          })
          .catch(() => {
            // Offline, not published, or not valid: keep what is shown.
          })
          .finally(() => (this.#program2027Request = null)),
      );
    }

    return this.#program2027Request;
  }

  // Like the archive service (app/services/archive.js), goes through
  // WarpDrive's request manager, which rejects on a non-2xx response and
  // parses the JSON body. CloudFront answers a missing file with index.html
  // (for the router's deep links), so a missing file fails as invalid JSON.
  async #fetchJSON(url) {
    const controller = new AbortController();
    const timer = setTimeout(() => controller.abort(), TIMEOUT_MS);

    try {
      const { content } = await this.store.requestManager.request({
        url,
        method: 'GET',
        // Revalidates with the server each time, so a changed file shows up
        // at once instead of after the browser's cache expires.
        cache: 'no-cache',
        signal: controller.signal,
      });

      return content;
    } finally {
      clearTimeout(timer);
    }
  }
}

// The shape program-schedule.gjs needs: days with a label and sessions with
// a time. Anything else is ignored rather than shown half-broken.
function isValidProgram(days) {
  return (
    Array.isArray(days) &&
    days.length > 0 &&
    days.every(
      (day) =>
        typeof day?.label === 'string' &&
        Array.isArray(day.sessions) &&
        day.sessions.every((session) => typeof session?.time === 'string'),
    )
  );
}
