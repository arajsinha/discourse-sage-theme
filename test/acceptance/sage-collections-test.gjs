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

acceptance("SAGE theme | SageCollections", function (needs) {
  needs.pretender((server, helper) => {
    server.get("/sage/collections/featured.json", () =>
      helper.response(COLLECTIONS_FIXTURE)
    );
  });

  test("renders the section heading", async function (assert) {
    await visit("/");

    assert
      .dom(".sage-collections .sage-collections__heading")
      .exists("section heading is rendered");
  });

  test("renders a card for each collection", async function (assert) {
    await visit("/");

    assert
      .dom(".sage-collections .sage-collection-card")
      .exists({ count: 2 }, "renders one card per collection returned");
  });

  test("each card shows the collection title", async function (assert) {
    await visit("/");

    assert
      .dom(
        ".sage-collections .sage-collection-card:first-child .sage-collection-card__title"
      )
      .hasText("CAP Guides", "first card title is rendered");
  });

  test("each card shows the item count meta", async function (assert) {
    await visit("/");

    assert
      .dom(
        ".sage-collections .sage-collection-card:first-child .sage-collection-card__card-meta"
      )
      .exists("card-meta element is rendered for first card");
  });

  test("see-all link targets /collections", async function (assert) {
    await visit("/");

    assert
      .dom(".sage-collections .sage-collections__see-all")
      .hasAttribute(
        "href",
        "/collections",
        "see-all link points to /collections"
      );
  });
});

acceptance("SAGE theme | SageCollections — empty state", function (needs) {
  needs.pretender((server, helper) => {
    server.get("/sage/collections/featured.json", () =>
      helper.response(EMPTY_FIXTURE)
    );
  });

  test("shows __empty when no collections are returned", async function (assert) {
    await visit("/");

    assert
      .dom(".sage-collections__empty")
      .exists("empty state element is rendered when there are no collections");
    assert
      .dom(".sage-collection-card")
      .doesNotExist("no collection cards rendered when list is empty");
  });
});
