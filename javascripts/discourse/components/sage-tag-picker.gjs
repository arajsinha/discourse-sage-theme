import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { on } from "@ember/modifier";
import { action } from "@ember/object";
import { themePrefix } from "virtual:theme";
import { ajax } from "discourse/lib/ajax";
import DiscourseURL from "discourse/lib/url";
import { i18n } from "discourse-i18n";

// Tags dropdown for the homepage rail: all public tags sorted by topic count,
// shown as "name × count". Selecting one opens that tag's topic list.
export default class SageTagPicker extends Component {
  #tags = tracked([]);

  constructor() {
    super(...arguments);
    this.#load();
  }

  get tags() {
    return this.#tags.value;
  }

  @action
  onSelect(event) {
    const slug = event.target.value;
    if (slug) {
      DiscourseURL.routeTo(`/tag/${encodeURIComponent(slug)}`);
    }
  }

  async #load() {
    try {
      const response = await ajax("/tags.json");
      this.#tags.value = (response.tags ?? [])
        .filter((t) => !t.pm_only)
        .sort((a, b) => (b.count ?? 0) - (a.count ?? 0))
        .map((t) => ({
          slug: t.slug ?? t.id,
          name: t.name ?? t.text,
          count: t.count ?? 0,
        }));
    } catch {
      this.#tags.value = [];
    }
  }

  <template>
    <section class="sage-tag-picker">
      <h3 class="sage-tag-picker__heading">{{i18n
          (themePrefix "sage.tags.heading")
        }}</h3>
      <select class="sage-tag-picker__select" {{on "change" this.onSelect}}>
        <option value="">{{i18n (themePrefix "sage.tags.placeholder")}}</option>
        {{#each this.tags as |tag|}}
          <option value={{tag.slug}}>{{tag.name}} × {{tag.count}}</option>
        {{/each}}
      </select>
    </section>
  </template>
}
