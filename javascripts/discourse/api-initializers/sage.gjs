import { themePrefix } from "virtual:theme";
import { apiInitializer } from "discourse/lib/api";
import { i18n } from "discourse-i18n";
import SageHome from "../components/sage-home.gjs";
import SageSearch from "../components/sage-search.gjs";

export default apiInitializer((api) => {
  api.renderInOutlet("custom-homepage", SageHome);
  api.renderInOutlet("header-contents__after", SageSearch);

  // "/" is the welcome page (the custom SAGE homepage); this sidebar link,
  // shown above Topics, returns to it from anywhere.
  api.addCommunitySectionLink(
    (BaseSectionLink) =>
      class extends BaseSectionLink {
        get name() {
          return "welcome";
        }

        get href() {
          return "/";
        }

        get prefixValue() {
          return "house";
        }

        get text() {
          return i18n(themePrefix("sage.sidebar.welcome"));
        }

        get title() {
          return this.text;
        }

        get currentWhen() {
          return this.router.currentRouteName === "discovery.custom";
        }
      }
  );

  // "Unanswered" in the discovery navigation bar: unsolved topics in the
  // SAP Q&A category (the discourse-solved plugin exposes this as a
  // ?solved=unsolved filter rather than a standalone route in this version).
  api.addNavigationBarItem({
    name: "unanswered",
    displayName: i18n(themePrefix("sage.nav.unanswered")),
    href: "/c/sap-q-a/9/l/latest?solved=unsolved",
  });
});
