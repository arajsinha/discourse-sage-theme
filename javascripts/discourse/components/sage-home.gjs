import bodyClass from "discourse/helpers/body-class";
import SageActivityRail from "./sage-activity-rail.gjs";
import SageContributors from "./sage-contributors.gjs";
import SageDomains from "./sage-domains.gjs";
import SageHero from "./sage-hero.gjs";
import SageTags from "./sage-tags.gjs";
import SageTrending from "./sage-trending.gjs";
import SageUnanswered from "./sage-unanswered.gjs";

export default <template>
  {{bodyClass "sage-homepage"}}
  <div class="sage-home">
    <section class="sage-home__hero-band">
      <div class="sage-home__hero-col">
        <SageHero />
        <SageDomains />
        <SageTags />
      </div>
      <SageActivityRail />
    </section>

    <section class="sage-home__three-col-band">
      <SageTrending />
      <SageUnanswered />
      <SageContributors />
    </section>
  </div>
</template>
