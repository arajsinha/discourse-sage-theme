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

  // "Collections" sidebar link -> the /collections gallery page, so curated
  // collections are reachable from anywhere (not only the homepage strip).
  api.addCommunitySectionLink(
    (BaseSectionLink) =>
      class extends BaseSectionLink {
        get name() {
          return "collections";
        }

        get href() {
          return "/collections";
        }

        get prefixValue() {
          return "layer-group";
        }

        get text() {
          return i18n(themePrefix("sage.sidebar.collections"));
        }

        get title() {
          return this.text;
        }

        get currentWhen() {
          return this.router.currentRouteName === "sage-collections";
        }
      }
  );

  // "Unanswered" in the discovery navigation bar -> the SAP Q&A category
  // filtered to unsolved topics. discourse-solved exposes this as a
  // ?solved=no list filter (its own breadcrumb dropdown maps unsolved->"no").
  // A plain `href` with a query string is not navigated client-side by the
  // nav bar, so `customHref` computes the link and `forceActive` highlights it.
  api.addNavigationBarItem({
    name: "unanswered",
    displayName: i18n(themePrefix("sage.nav.unanswered")),
    customHref: () => "/c/sap-q-a/9?solved=no",
    forceActive: (category, args, router) =>
      router.currentURL === "/c/sap-q-a/9?solved=no",
  });
});
