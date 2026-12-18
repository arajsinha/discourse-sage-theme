import { visit } from "@ember/test-helpers";
import { test } from "qunit";
import { acceptance } from "discourse/tests/helpers/qunit-helpers";

const COLLECTIONS_FIXTURE = {
  collections: [
    {
      id: 1,
      title: "CAP Guides",
      description: "Cloud Application Programming Model guides and tutorials.",
      item_count: 12,
      topic_id: 100,
      slug: "cap-guides",
      url: "/collections/cap-guides",
    },
    {
      id: 2,
      title: "BTP Security",
      description: "Security patterns for SAP Business Technology Platform.",
      item_count: 7,
      topic_id: 200,
      slug: "btp-security",
      url: "/collections/btp-security",
    },
  ],
};

const EMPTY_FIXTURE = {
  collections: [],
};

acceptance(
  "SAGE theme | SageCollectionsPage — /collections route",
  function (needs) {
    needs.pretender((server, helper) => {
      server.get("/sage/collections.json", () =>
        helper.response(COLLECTIONS_FIXTURE)
      );
    });

    test("renders the page title heading", async function (assert) {
      await visit("/collections");

      assert
        .dom(".sage-collections-page")
        .exists("page wrapper .sage-collections-page is rendered");

      assert
        .dom(".sage-collections-page__title")
        .exists("page title heading is rendered");
    });

    test("renders a card for each collection", async function (assert) {
      await visit("/collections");

      assert
        .dom(".sage-collections-page .sage-collection-card")
        .exists({ count: 2 }, "renders one card per collection returned");
    });

    test("each card shows the collection title", async function (assert) {
      await visit("/collections");

      assert
        .dom(
          ".sage-collections-page .sage-collection-card:first-child .sage-collection-card__title"
        )
        .hasText("CAP Guides", "first card title is rendered");
    });

    test("each card shows the item count meta", async function (assert) {
      await visit("/collections");

      assert
        .dom(
          ".sage-collections-page .sage-collection-card:first-child .sage-collection-card__card-meta"
        )
        .exists("card-meta element is rendered for first card");
    });

    test("each card links to the collection url", async function (assert) {
      await visit("/collections");

      assert
        .dom(".sage-collections-page .sage-collection-card:first-child")
        .hasAttribute(
          "href",
          "/collections/cap-guides",
          "first card links to the collection url"
        );
    });
  }
);

acceptance("SAGE theme | SageCollectionsPage — empty state", function (needs) {
  needs.pretender((server, helper) => {
    server.get("/sage/collections.json", () => helper.response(EMPTY_FIXTURE));
  });

  test("shows __empty when no collections are returned", async function (assert) {
    await visit("/collections");

    assert
      .dom(".sage-collections-page__empty")
      .exists("empty state element is rendered when there are no collections");

    assert
      .dom(".sage-collection-card")
      .doesNotExist("no collection cards rendered when list is empty");
  });
});
