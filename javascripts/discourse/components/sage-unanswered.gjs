import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { settings, themePrefix } from "virtual:theme";
import { ajax } from "discourse/lib/ajax";
import Category from "discourse/models/category";
import { i18n } from "discourse-i18n";
import SageKnowledgeRow from "./sage-knowledge-row.gjs";

// Top unanswered questions: topics from /latest.json with no replies
// (posts_count <= 1) and no accepted answer. "Unanswered" is derived
// client-side from fields present on every topic-list item, so the column
// works without a dedicated route or plugin filter. try/catch -> [].
export default class SageUnanswered extends Component {
  #topics = tracked([]);

  constructor() {
    super(...arguments);
    this.#loadUnanswered();
  }

  get topics() {
    return this.#topics.value;
  }

  async #loadUnanswered() {
    try {
      const response = await ajax("/latest.json");
      const list = response.topic_list?.topics ?? [];
      this.#topics.value = list
        .filter((t) => this.#isUnanswered(t))
        .slice(0, 5)
        .map((t) => this.#shape(t));
    } catch {
      this.#topics.value = [];
    }
  }

  #isUnanswered(topic) {
    const noReplies = (topic.posts_count ?? 1) <= 1;
    return noReplies && !topic.has_accepted_answer;
  }

  #shape(topic) {
    return {
      id: topic.id,
      title: topic.title,
      href: `/t/${topic.slug}/${topic.id}`,
      category: Category.findById(topic.category_id),
    };
  }

  <template>
    {{#if this.topics.length}}
      <section class="sage-unanswered" ...attributes>
        <h3 class="sage-unanswered__heading">
          {{i18n (themePrefix "sage.unanswered.heading")}}
        </h3>
        <ul class="sage-unanswered__list">
          {{#each this.topics as |topic|}}
            <SageKnowledgeRow
              @category={{topic.category}}
              @href={{topic.href}}
              @title={{topic.title}}
            />
          {{/each}}
        </ul>
        <a class="sage-see-all" href="/c/sap-q-a/9/l/latest?solved=unsolved">
          {{i18n (themePrefix "sage.unanswered.see_all")}}
        </a>
      </section>
    {{/if}}
  </template>
}
