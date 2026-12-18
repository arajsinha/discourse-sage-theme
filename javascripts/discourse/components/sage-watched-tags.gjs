import Component from "@glimmer/component";
import { service } from "@ember/service";
import { themePrefix } from "virtual:theme";
import { i18n } from "discourse-i18n";

// Homepage rail card listing the current user's watched tags as clickable
// links to each tag's topic list. Per-user data from currentUser.watched_tags
// (an array of tag names). Hidden entirely for anonymous visitors.
export default class SageWatchedTags extends Component {
  @service currentUser;

  get tags() {
    return this.currentUser?.watched_tags ?? [];
  }

  <template>
    {{#if this.currentUser}}
      <section class="sage-watched-tags">
        <h3 class="sage-watched-tags__heading">{{i18n
            (themePrefix "sage.watched_tags.heading")
          }}</h3>
        {{#if this.tags.length}}
          <ul class="sage-watched-tags__list">
            {{#each this.tags as |tag|}}
              <li class="sage-watched-tags__item">
                <a class="sage-watched-tags__link" href="/tag/{{tag}}">#{{tag}}</a>
              </li>
            {{/each}}
          </ul>
        {{else}}
          <p class="sage-watched-tags__empty">{{i18n
              (themePrefix "sage.watched_tags.empty")
            }}</p>
        {{/if}}
      </section>
    {{/if}}
  </template>
}
