import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { trustHTML } from "@ember/template";
import { settings, themePrefix } from "virtual:theme";
import { ajax } from "discourse/lib/ajax";
import dConcatClass from "discourse/ui-kit/helpers/d-concat-class";
import { i18n } from "discourse-i18n";

export default class SageDomains extends Component {
  #domains = tracked([]);

  constructor() {
    super(...arguments);
    this.#load();
  }

  get domains() {
    return this.#domains.value;
  }

  swatchStyle(color) {
    return color ? trustHTML(`background-color: #${color}`) : null;
  }

  async #load() {
    try {
      const response = await ajax("/categories.json");
      const all = response.category_list?.categories ?? [];
      const limit = 5;
      this.#domains.value = all
        .filter((c) => !c.parent_category_id)
        .slice(0, limit)
        .map((c) => ({
          id: c.id,
          slug: c.slug,
          name: c.name,
          count: c.topic_count ?? 0,
          color: c.color || null,
        }));
    } catch {
      this.#domains.value = [];
    }
  }

  <template>
    {{#if this.domains.length}}
      <section class="sage-domains" ...attributes>
        <h3 class="sage-domains__heading">
          {{i18n (themePrefix "sage.domains.heading")}}
        </h3>
        {{#each this.domains as |domain|}}
          <a class="sage-domain-card" href="/c/{{domain.slug}}/{{domain.id}}">
            <span
              aria-hidden="true"
              class={{dConcatClass
                "sage-domain-card__swatch"
                (unless domain.color "sage-domain-card__swatch--fallback")
              }}
              style={{this.swatchStyle domain.color}}
            ></span>
            <span class="sage-domain-card__name">{{domain.name}}</span>
            <span class="sage-domain-card__count">
              {{i18n (themePrefix "sage.domains.items") count=domain.count}}
            </span>
          </a>
        {{/each}}
        <a class="sage-domains__see-all" href="/categories">
          {{i18n (themePrefix "sage.domains.see_all")}}
        </a>
      </section>
    {{/if}}
  </template>
}
