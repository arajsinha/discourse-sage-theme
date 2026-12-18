import { themePrefix } from "virtual:theme";
import DiscourseRoute from "discourse/routes/discourse";
import { i18n } from "discourse-i18n";

export default class SageCollectionsRoute extends DiscourseRoute {
  titleToken() {
    return i18n(themePrefix("sage.collections.page_title"));
  }
}
