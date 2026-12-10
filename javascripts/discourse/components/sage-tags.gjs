import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { settings, themePrefix } from "virtual:theme";
import { ajax } from "discourse/lib/ajax";
import { i18n } from "discourse-i18n";

// Browse by tags: compact tag cards from /tags.json. Smaller than the domain
// cards so many fit. Public (non-PM) tags only, sorted by topic count desc,
// capped at tags_limit. Links to /tag/{slug}. try/catch -> [].
export default class SageTags extends Component {
  #tags = tracked([]);

  constructor() {
    super(...arguments);
    this.#load();
  }

  get tags() {
    return this.#tags.value;
  }

  async #load() {
    try {
      const response = await ajax("/tags.json");
      const all = response.tags ?? [];
      this.#tags.value = all
        .filter((t) => !t.pm_only)
        .sort((a, b) => (b.count ?? 0) - (a.count ?? 0))
        .slice(0, settings.tags_limit)
        .map((t) => ({
          id: t.id,
          slug: t.slug,
          name: t.name ?? t.text,
          count: t.count ?? 0,
        }));
    } catch {
      this.#tags.value = [];
    }
  }

  <template>
    <section class="sage-tags" ...attributes>
      <h3 class="sage-tags__heading">
        {{i18n (themePrefix "sage.tags.heading")}}
      </h3>
      {{#if this.tags.length}}
        <div class="sage-tags__grid">
          {{#each this.tags as |tag|}}
            <a class="sage-tag-card" href="/tag/{{tag.slug}}">
              <span class="sage-tag-card__name">{{tag.name}}</span>
              <span class="sage-tag-card__count">{{tag.count}}</span>
            </a>
          {{/each}}
        </div>
      {{else}}
        <p class="sage-tags__empty">{{i18n (themePrefix "sage.tags.empty")}}</p>
      {{/if}}
    </section>
  </template>
}
