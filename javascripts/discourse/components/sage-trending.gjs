import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { settings, themePrefix } from "virtual:theme";
import { ajax } from "discourse/lib/ajax";
import Category from "discourse/models/category";
import dAgeWithTooltip from "discourse/ui-kit/helpers/d-age-with-tooltip";
import { i18n } from "discourse-i18n";
import SageKnowledgeRow from "./sage-knowledge-row.gjs";

export default class SageTrending extends Component {
  #topics = tracked([]);

  constructor() {
    super(...arguments);
    this.#loadTrending();
  }

  get topics() {
    return this.#topics.value;
  }

  async #loadTrending() {
    try {
      const response = await ajax("/top.json", {
        data: { period: "weekly" },
      });
      let list = response.topic_list?.topics ?? [];
      // On a quiet forum /top can be empty; fall back to latest so the
      // Trending card still shows something rather than disappearing.
      if (list.length === 0) {
        const latest = await ajax("/latest.json");
        list = latest.topic_list?.topics ?? [];
      }
      this.#topics.value = list.slice(0, 5).map((t) => this.#shape(t));
    } catch {
      this.#topics.value = [];
    }
  }

  #shape(topic) {
    return {
      id: topic.id,
      title: topic.title,
      href: `/t/${topic.slug}/${topic.id}`,
      category: Category.findById(topic.category_id),
      meta: topic.last_posted_at ?? topic.bumped_at,
    };
  }

  <template>
    {{#if this.topics.length}}
      <section class="sage-trending" ...attributes>
        <h3 class="sage-trending__heading">
          {{i18n (themePrefix "sage.trending.heading")}}
        </h3>
        <ul class="sage-trending__list">
          {{#each this.topics as |topic|}}
            <SageKnowledgeRow
              @category={{topic.category}}
              @href={{topic.href}}
              @meta={{dAgeWithTooltip topic.meta}}
              @title={{topic.title}}
            />
          {{/each}}
        </ul>
        <a class="sage-see-all" href="/top">
          {{i18n (themePrefix "sage.trending.see_all")}}
        </a>
      </section>
    {{/if}}
  </template>
}
