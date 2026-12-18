import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { service } from "@ember/service";
import { themePrefix } from "virtual:theme";
import { ajax } from "discourse/lib/ajax";
import { i18n } from "discourse-i18n";

// The signed-in user's total reputation across all tags, with their top tags.
// Reads /sage-rep/me. Hidden for anonymous users.
export default class SageReputation extends Component {
  @service currentUser;

  #total = tracked(null);
  #tags = tracked([]);

  constructor() {
    super(...arguments);
    if (this.currentUser) {
      this.#load();
    }
  }

  get show() {
    return this.currentUser && this.#total.value !== null;
  }

  get total() {
    return this.#total.value;
  }

  get tags() {
    return this.#tags.value;
  }

  async #load() {
    try {
      const data = await ajax("/sage-rep/me");
      this.#total.value = data.total ?? 0;
      this.#tags.value = data.tags ?? [];
    } catch {
      this.#total.value = null;
    }
  }

  <template>
    {{#if this.show}}
      <section class="sage-reputation-box">
        <h3 class="sage-reputation-box__heading">{{i18n
            (themePrefix "sage.reputation.heading")
          }}</h3>
        <div class="sage-reputation-box__total">{{this.total}}</div>
        {{#if this.tags.length}}
          <ul class="sage-reputation-box__tags">
            {{#each this.tags as |tag|}}
              <li class="sage-reputation-box__tag">
                <a href="/experts/{{tag.tag_name}}">{{tag.tag_name}}</a>
                <span
                  class="sage-reputation-box__tag-score"
                >{{tag.score}}</span>
              </li>
            {{/each}}
          </ul>
        {{else}}
          <p class="sage-reputation-box__hint">{{i18n
              (themePrefix "sage.reputation.hint")
            }}</p>
        {{/if}}
      </section>
    {{/if}}
  </template>
}
