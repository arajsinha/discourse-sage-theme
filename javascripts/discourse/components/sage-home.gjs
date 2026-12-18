import bodyClass from "discourse/helpers/body-class";
import SageActivityRail from "./sage-activity-rail.gjs";
import SageCollections from "./sage-collections.gjs";
import SageContributors from "./sage-contributors.gjs";
import SageDomains from "./sage-domains.gjs";
import SageReputation from "./sage-reputation.gjs";
import SageTagPicker from "./sage-tag-picker.gjs";
import SageTrending from "./sage-trending.gjs";
import SageWatchedTags from "./sage-watched-tags.gjs";
import SageUnanswered from "./sage-unanswered.gjs";

export default <template>
  {{bodyClass "sage-homepage"}}
  <div class="sage-home sage-home--two-col">
    <main class="sage-home__main">
      <SageTrending />
      <SageActivityRail />
      <SageCollections />
      <SageUnanswered />
      <SageDomains />
    </main>

    <aside class="sage-home__rail">
      <SageReputation />
      <SageTagPicker />
      <SageWatchedTags />
      <SageContributors />
    </aside>
  </div>
</template>
