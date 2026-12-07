#!/usr/bin/env bash
# French pages and contents of the shop: WooCommerce pages renamed (Boutique,
# Panier, Commande, Mon compte), WordPress sample content trashed, default
# categories renamed "Non classé", and the content pages L'atelier, Le magasin
# and Livraison et retours created or updated from scripts/pages/*.html.
# Idempotent: WooCommerce pages are found by their option, content pages by
# their slug, samples by their slug; a replay changes nothing once applied.
# Never starts the stack: it must already run (main checkout).
# Usage: scripts/setup-pages.sh
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
# No load_env: no variable from .env is needed here (plain WP-CLI, no wp wc).

PAGES_DIR=/scripts/pages   # ./scripts is mounted read-only in the cli service

# --- Preconditions ------------------------------------------------------------

require_stack() {
  local running s
  running="$(docker compose ps --status running --services 2>/dev/null || true)"
  for s in db wordpress; do
    grep -qx "$s" <<<"$running" \
      || die "service '$s' is not running. Start the main stack first (docker compose up -d in the main checkout); this script never starts or recreates it."
  done
  wp core is-installed >/dev/null 2>&1 || die "WordPress is not installed: run scripts/install.sh first"
  wp plugin is-active woocommerce >/dev/null 2>&1 || die "WooCommerce is not active: run scripts/install.sh first"
  command -v jq >/dev/null || die "jq is required on the host"
}

# --- WooCommerce pages ----------------------------------------------------------

setup_wc_pages() {
  log "WooCommerce pages: Boutique, Panier, Commande, Mon compte (found by their option)"
  wp eval '
    // Only title and slug change: keep the WooCommerce block markup out of kses.
    kses_remove_filters();
    $wanted = [
      "woocommerce_shop_page_id"      => ["Boutique", "boutique"],
      "woocommerce_cart_page_id"      => ["Panier", "panier"],
      "woocommerce_checkout_page_id"  => ["Commande", "commande"],
      "woocommerce_myaccount_page_id" => ["Mon compte", "mon-compte"],
    ];
    foreach ($wanted as $option => [$title, $slug]) {
      $id = (int) get_option($option);
      $page = $id ? get_post($id) : null;
      if (!$page || $page->post_type !== "page" || $page->post_status === "trash") {
        fwrite(STDERR, "$option does not point to a live page (WooCommerce > Status > Tools > Create default pages)\n"); exit(1);
      }
      if ($page->post_title === $title && $page->post_name === $slug) { echo "  page #$id $slug unchanged\n"; continue; }
      // Another page holding the slug would turn ours into "$slug-2": refuse instead.
      $taken = get_posts(["post_type" => "page", "name" => $slug, "post_status" => "any", "exclude" => [$id], "fields" => "ids"]);
      if ($taken) { fwrite(STDERR, "slug $slug already used by page #" . implode(", #", $taken) . "\n"); exit(1); }
      $res = wp_update_post(["ID" => $id, "post_title" => $title, "post_name" => $slug], true);
      if (is_wp_error($res)) { fwrite(STDERR, "page #$id: " . $res->get_error_message() . "\n"); exit(1); }
      if (get_post($id)->post_name !== $slug) { fwrite(STDERR, "page #$id did not get the slug $slug\n"); exit(1); }
      echo "  page #$id renamed: {$page->post_title} ({$page->post_name}) -> $title ($slug)\n";
    }
  '
  # Rewrite rules hold the shop slug (product archive): rebuild them in a new
  # process so the renamed shop page is taken into account. Same rules on a replay.
  wp rewrite flush >/dev/null
  log "  rewrite rules refreshed"
}

# --- WordPress samples ----------------------------------------------------------

trash_samples() {
  log "Samples: page sample-page and post hello-world moved to the trash"
  local type slug ids id
  for spec in page:sample-page post:hello-world; do
    type=${spec%%:*} slug=${spec#*:}
    # A trashed post gets the slug "<slug>__trashed": a replay finds nothing.
    ids="$(wp post list --post_type="$type" --name="$slug" --post_status=publish,draft,pending,private,future \
      --field=ID | tr -d '\r')"
    if [ -z "$ids" ]; then
      log "  $type $slug: none (already in the trash or removed)"
      continue
    fi
    for id in $ids; do
      wp post delete "$id" >/dev/null   # no --force: trash, restorable
      log "  $type $slug #$id moved to the trash"
    done
  done
}

rename_uncategorized() {
  log "Default categories: uncategorized renamed \"Non classé\" (posts, and products if present)"
  wp eval '
    foreach (["category", "product_cat"] as $tax) {
      $term = get_term_by("slug", "uncategorized", $tax);
      if (!$term) { echo "  $tax uncategorized: none\n"; continue; }
      if ($term->name === "Non classé") { echo "  $tax #{$term->term_id} unchanged\n"; continue; }
      $res = wp_update_term($term->term_id, $tax, ["name" => "Non classé"]);
      if (is_wp_error($res)) { fwrite(STDERR, "$tax: " . $res->get_error_message() . "\n"); exit(1); }
      echo "  $tax #{$term->term_id} renamed: {$term->name} -> Non classé\n";
    }
  '
}

# --- Content pages ----------------------------------------------------------------

# page_id_by_slug <slug>: id of a non-trashed page with this slug, or empty
# (same lookup as the legal pages of scripts/setup-vente.sh).
page_id_by_slug() {
  wp post list --post_type=page --name="$1" --post_status=publish,draft,pending,private \
    --field=ID --posts_per_page=1 | tr -d '\r[:space:]'
}

# upsert_content_page <slug> <title> <file>: create the page, or update it only
# when its title, status or content differs from the repository.
upsert_content_page() {
  local slug=$1 title=$2 file=$3 id current
  [ -f "$ROOT/scripts/pages/$file" ] || die "missing scripts/pages/$file"
  id="$(page_id_by_slug "$slug")"
  if [ -z "$id" ]; then
    id="$(wp post create "$PAGES_DIR/$file" --post_type=page --post_status=publish \
      --post_name="$slug" --post_title="$title" --porcelain | tr -d '\r[:space:]')"
    [[ "$id" =~ ^[0-9]+$ ]] || die "page creation failed for $slug"
    # Slug already taken (another post type, an attachment): WordPress would have
    # saved "$slug-2" and every replay would create one more page. Stop instead.
    current="$(wp post get "$id" --field=post_name | tr -d '\r[:space:]')"
    [ "$current" = "$slug" ] \
      || die "page #$id was created with the slug '$current' instead of '$slug' (slug already used): free the slug, trash page #$id, then replay"
    log "  page $slug created (#$id)"
    return
  fi
  current="$(wp post get "$id" --format=json)"
  if [ "$(jq -r .post_title <<<"$current")" = "$title" ] \
    && [ "$(jq -r .post_status <<<"$current")" = "publish" ] \
    && [ "$(jq -r .post_content <<<"$current")" = "$(cat "$ROOT/scripts/pages/$file")" ]; then
    log "  page $slug #$id unchanged"
    return
  fi
  wp post update "$id" "$PAGES_DIR/$file" --post_status=publish \
    --post_name="$slug" --post_title="$title" >/dev/null
  log "  page $slug #$id updated"
}

setup_content_pages() {
  log "Content pages: L’atelier, Le magasin, Livraison et retours"
  upsert_content_page atelier "L’atelier" atelier.html
  upsert_content_page le-magasin "Le magasin" le-magasin.html
  upsert_content_page livraison-et-retours "Livraison et retours" livraison-et-retours.html
}

require_stack
setup_wc_pages
trash_samples
rename_uncategorized
setup_content_pages
log "Done: French pages and contents applied (WooCommerce pages, samples, categories, content pages)"
