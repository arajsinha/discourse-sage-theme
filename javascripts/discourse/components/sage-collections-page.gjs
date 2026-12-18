import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { themePrefix } from "virtual:theme";
import { ajax } from "discourse/lib/ajax";
import { i18n } from "discourse-i18n";

export default class SageCollectionsPage extends Component {
  #collections = tracked([]);

  constructor() {
    super(...arguments);
    this.#loadAll();
  }

  get collections() {
    return this.#collections.value;
  }

  async #loadAll() {
    try {
      const response = await ajax("/sage/collections");
      const list = response.collections ?? [];
      this.#collections.value = list.map((c) => this.#shape(c));
    } catch {
      this.#collections.value = [];
    }
  }

  #shape(c) {
    return {
      id: c.id,
      title: c.title,
      description: c.description,
      itemCount: c.item_count,
      url: c.url,
    };
  }

  <template>
    <div class="sage-collections-page" ...attributes>
      <h1 class="sage-collections-page__title">
        {{i18n (themePrefix "sage.collections.page_title")}}
      </h1>
      {{#if this.collections.length}}
        <div class="sage-collections-page__grid">
          {{#each this.collections as |c|}}
            <a class="sage-collection-card" href={{c.url}}>
              <span class="sage-collection-card__title">{{c.title}}</span>
              <span class="sage-collection-card__desc">{{c.description}}</span>
              <span class="sage-collection-card__card-meta">
                {{i18n
                  (themePrefix "sage.collections.items")
                  count=c.itemCount
                }}
              </span>
            </a>
          {{/each}}
        </div>
      {{else}}
        <p class="sage-collections-page__empty">
          {{i18n (themePrefix "sage.collections.empty")}}
        </p>
      {{/if}}
    </div>
  </template>
}
