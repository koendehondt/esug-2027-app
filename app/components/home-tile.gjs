import Component from '@glimmer/component';
import { action } from '@ember/object';
import { LinkTo } from '@ember/routing';
import { service } from '@ember/service';
import { on } from '@ember/modifier';
import { modifier } from 'ember-modifier';

const setBackgroundImage = modifier((element, [url]) => {
  if (url) {
    element.style.setProperty('--tile-image', `url("${url}")`);
  }
});

const TileBody = <template>
  <div class="home-tile-content">
    <h3 class="home-tile-title">{{@tile.title}}</h3>
    <p class="home-tile-summary">{{@tile.summary}}</p>
    {{#if @tile.date}}
      <p class="home-tile-date">{{@tile.date}}</p>
    {{/if}}
  </div>
  {{#unless @tile.active}}
    <span class="home-tile-badge">{{if @tile.badge @tile.badge "Coming soon"}}</span>
  {{/unless}}
</template>;

const TAP_COUNT_THRESHOLD = 5;
const TAP_RESET_MS = 1500;

export default class HomeTile extends Component {
  @service router;
  @service clock;

  // A tile with a `schedule(today)` function (see app/data/home-tiles.js)
  // changes on given dates: what it returns for today overrides the tile's
  // own fields, such as `active` and `date`.
  get tile() {
    const tile = this.args.tile;
    return tile.schedule ? { ...tile, ...tile.schedule(this.clock.now()) } : tile;
  }

  tapCount = 0;
  lastTapTime = 0;

  // Two hidden ways to preview an inactive tile's page early, ahead of its
  // official activation date: shift-click (desktop) or 5 quick taps
  // (touch/phone). Not a public affordance — for content authors only.
  // Most tiles link to a plain static route ("venue", "program", ...), but
  // an archive tile links to the "archive" route's :year dynamic segment,
  // so it carries a `routeModels` array (e.g. `[2026]`) alongside its
  // `routeName`. Default to no models for every other tile.
  get routeModels() {
    return this.tile.routeModels ?? [];
  }

  @action
  handleInactiveClick(event) {
    const routeName = this.tile.routeName;
    if (!routeName) {
      return;
    }

    if (event.shiftKey) {
      event.preventDefault();
      this.router.transitionTo(routeName, ...this.routeModels);
      return;
    }

    const now = Date.now();
    if (now - this.lastTapTime > TAP_RESET_MS) {
      this.tapCount = 0;
    }
    this.tapCount += 1;
    this.lastTapTime = now;

    if (this.tapCount >= TAP_COUNT_THRESHOLD) {
      this.tapCount = 0;
      event.preventDefault();
      this.router.transitionTo(routeName, ...this.routeModels);
    }
  }

  <template>
    {{#if this.tile.active}}
      <LinkTo
        @route={{this.tile.routeName}}
        @models={{this.routeModels}}
        class="home-tile home-tile-active"
        {{setBackgroundImage this.tile.image this.tile.imagePosition}}
      >
        <TileBody @tile={{this.tile}} />
      </LinkTo>
    {{else}}
      {{! template-lint-disable no-invalid-interactive }}
      {{! Not a general-purpose interactive element: shift-click / 5-tap is a
        hidden preview shortcut for content authors, not a public
        affordance, so this intentionally isn't exposed as a button/link to
        everyone. }}
      <div
        class="home-tile home-tile-inactive"
        {{setBackgroundImage this.tile.image this.tile.imagePosition}}
        {{on "click" this.handleInactiveClick}}
      >
        <TileBody @tile={{this.tile}} />
      </div>
    {{/if}}
  </template>
}
