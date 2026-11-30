import currentEdition from 'esug-2027-app/data/current-edition';
import { startOfDay } from 'esug-2027-app/utils/dates';

// Whether the conference program counts as confirmed on `today`: from
// currentEdition.programConfirmed on. Used by the Conference Program page
// (app/templates/program.gjs) and tile (app/data/home-tiles.js).
export default function programIsConfirmed(today) {
  return today >= startOfDay(currentEdition.programConfirmed);
}
