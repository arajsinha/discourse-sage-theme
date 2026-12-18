import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { themePrefix } from "virtual:theme";
import { ajax } from "discourse/lib/ajax";
import Category from "discourse/models/category";
import dAgeWithTooltip from "discourse/ui-kit/helpers/d-age-with-tooltip";
import dCategoryLink from "discourse/ui-kit/helpers/d-category-link";
import { i18n } from "discourse-i18n";

export default class SageActivityRail extends Component {
  #topics = tracked([]);

  constructor() {
    super(...arguments);
    this.#load();
  }

  get topics() {
    return this.#topics.value;
  }

  async #load() {
    try {
      const response = await ajax("/latest.json");
      const list = response.topic_list?.topics ?? [];
      this.#topics.value = list.slice(0, 5).map((t) => this.#shape(t));
    } catch {
      this.#topics.value = [];
    }
  }

  #shape(topic) {
    return {
      id: topic.id,
      slug: topic.slug,
      title: topic.title,
      category: Category.findById(topic.category_id),
      age: topic.last_posted_at ?? topic.bumped_at,
    };
  }

  <template>
    {{#if this.topics.length}}
      <aside class="sage-activity-rail" ...attributes>
        <h3 class="sage-activity-rail__heading">
          {{i18n (themePrefix "sage.activity_rail.heading")}}
        </h3>
        <ul class="sage-activity-rail__list">
          {{#each this.topics as |topic|}}
            <li class="sage-activity-row">
              <a
                class="sage-activity-row__link"
                href="/t/{{topic.slug}}/{{topic.id}}"
              >{{topic.title}}</a>
              <div class="sage-activity-row__meta">
                {{#if topic.category}}
                  {{dCategoryLink topic.category hideParent=true}}
                {{/if}}
                <span class="sage-activity-row__age">{{dAgeWithTooltip
                    topic.age
                  }}</span>
              </div>
            </li>
          {{/each}}
        </ul>
        <a class="sage-see-all" href="/latest">
          {{i18n (themePrefix "sage.activity_rail.see_all")}}
        </a>
      </aside>
    {{/if}}
  </template>
}
