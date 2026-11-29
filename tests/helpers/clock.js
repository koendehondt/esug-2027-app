import { findAll } from '@ember/test-helpers';
import Service from '@ember/service';

// Makes the app believe it is `date` (see app/services/clock.js). Call it
// before the first visit().
export function setToday(owner, date) {
  owner.register(
    'service:clock',
    class FakeClock extends Service {
      now() {
        return date;
      }
    },
  );
}

// The home page tile with the given title.
export function homeTile(title) {
  return findAll('.home-tile').find((tile) => tile.querySelector('.home-tile-title')?.textContent === title);
}
