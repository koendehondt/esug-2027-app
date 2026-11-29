import Service from '@ember/service';

// The current date and time, for pages that change on a given date (the
// home page title, the Conference Registration page and tile). Tests
// register a fake clock to pick the date.
export default class ClockService extends Service {
  now() {
    return new Date();
  }
}
