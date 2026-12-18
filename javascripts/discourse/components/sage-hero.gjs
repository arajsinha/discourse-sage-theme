import { settings } from "virtual:theme";
import SageKnowledgeWave from "./sage-knowledge-wave.gjs";
import SageStatStrip from "./sage-stat-strip.gjs";

export default <template>
  <section class="sage-hero" ...attributes>
    <div class="sage-hero__inner">
      {{#if settings.hero_subtitle}}
        <p class="sage-hero__subtitle">{{settings.hero_subtitle}}</p>
      {{/if}}
      {{#if settings.hero_tagline}}
        <p class="sage-hero__tagline">{{settings.hero_tagline}}</p>
      {{/if}}
    </div>

    <SageKnowledgeWave />
    <SageStatStrip />
  </section>
</template>
