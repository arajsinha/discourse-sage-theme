import Component from "@glimmer/component";
import { service } from "@ember/service";
import { themePrefix } from "virtual:theme";
import { i18n } from "discourse-i18n";

// Homepage rail card listing the current user's watched tags as clickable
// links to each tag's topic list. Per-user data from currentUser.watched_tags.
// Elements may be objects ({ name, slug }) or plain strings depending on the
// Discourse version, so normalize both. Hidden entirely for anonymous visitors.
export default class SageWatchedTags extends Component {
  @service currentUser;

  get tags() {
    return (this.currentUser?.watched_tags ?? []).map((tag) => {
      if (typeof tag === "string") {
        return { name: tag, slug: tag };
      }
      return { name: tag.name ?? tag.slug ?? tag.id, slug: tag.slug ?? tag.name ?? tag.id };
    });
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
                <a
                  class="sage-watched-tags__link"
                  href="/tag/{{tag.slug}}"
                >#{{tag.name}}</a>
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
