import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { themePrefix } from "virtual:theme";
import { ajax } from "discourse/lib/ajax";
import { i18n } from "discourse-i18n";

export default class SageCollections extends Component {
  #collections = tracked([]);

  constructor() {
    super(...arguments);
    this.#loadFeatured();
  }

  get collections() {
    return this.#collections.value;
  }

  async #loadFeatured() {
    try {
      const response = await ajax("/sage/collections/featured");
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
    <section class="sage-collections" ...attributes>
      <h3 class="sage-collections__heading">
        {{i18n (themePrefix "sage.collections.heading")}}
      </h3>
      {{#if this.collections.length}}
        <div class="sage-collections__list">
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
        <a class="sage-collections__see-all" href="/collections">
          {{i18n (themePrefix "sage.collections.see_all")}}
        </a>
      {{else}}
        <p class="sage-collections__empty">
          {{i18n (themePrefix "sage.collections.empty")}}
        </p>
      {{/if}}
    </section>
  </template>
}
