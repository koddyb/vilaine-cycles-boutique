#!/usr/bin/env bash
# Sales settings of the shop: VAT, shipping to France, payment gateways,
# welcome coupon, legal pages and the mandatory terms checkbox at checkout.
# Idempotent: every object is looked up (tax by country/class, zone by name,
# methods by type and title, coupon by code, pages by option or slug) before
# being created; replaying updates in place and never creates a duplicate.
# Never starts the stack: it must already run (main checkout).
# Usage: scripts/setup-vente.sh
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
load_env

PAGES_DIR=/scripts/pages   # ./scripts is mounted read-only in the cli service
# WooCommerce REST commands exceed the CLI's default 128M PHP memory limit.
MEM=(--exec='ini_set("memory_limit", "512M");')
U=(--user="$WP_ADMIN_USER" "${MEM[@]}")

# Shipping costs. Shipping is taxable (French VAT applies to delivery at the
# rate of the goods) and WooCommerce takes taxable shipping costs EXCLUDING tax,
# even when product prices are entered tax included. Costs are therefore the
# customer-facing TTC price divided by 1.20:
#   Colissimo     6.90 TTC -> 5.75 HT (+ 1.15 VAT)
#   Point relais  4.90 TTC -> 4.083333 HT (+ 0.82 VAT once rounded)
COLISSIMO_HT="5.75"
RELAY_HT="4.083333"
FREE_SHIPPING_MIN="50"   # compared with the displayed (TTC) cart subtotal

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

# --- VAT ----------------------------------------------------------------------

setup_tax() {
  log "VAT: one standard rate FR 20 % (prices stay entered tax included)"
  wp option update woocommerce_calc_taxes "yes" >/dev/null
  [ "$(wp option get woocommerce_prices_include_tax)" = "yes" ] \
    || die "woocommerce_prices_include_tax is not 'yes': prices must be entered tax included (scripts/install.sh)"

  local ids n id
  ids="$(wp wc tax list "${U[@]}" --class=standard --per_page=100 --format=json \
    | jq -r '.[] | select(.country == "FR") | .id')"
  n="$(grep -c . <<<"$ids" || true)"
  local args=(--country=FR --state= --postcode= --city= --rate=20 --name=TVA --priority=1
    --compound=false --shipping=true --class=standard)
  if [ "$n" -eq 0 ]; then
    id="$(wp wc tax create "${U[@]}" "${args[@]}" --porcelain | tr -d '\r[:space:]')"
    log "  tax rate created (#$id)"
  else
    id="$(head -n1 <<<"$ids")"
    wp wc tax update "$id" "${U[@]}" "${args[@]}" >/dev/null
    log "  tax rate #$id updated"
    [ "$n" -eq 1 ] || log "  WARNING: $n FR standard rates found, only #$id is managed; remove the others in WooCommerce > Settings > Tax"
  fi
}

# --- Shipping -----------------------------------------------------------------

setup_shipping() {
  log "Shipping zone France: Colissimo 6,90 €, Point relais 4,90 €, Colissimo free from ${FREE_SHIPPING_MIN} €"
  COLISSIMO_HT="$COLISSIMO_HT" RELAY_HT="$RELAY_HT" FREE_MIN="$FREE_SHIPPING_MIN" \
  docker compose run --rm -T -e COLISSIMO_HT -e RELAY_HT -e FREE_MIN cli wp eval '
    $zone = null;
    foreach (WC_Shipping_Zones::get_zones() as $z) {
      if ($z["zone_name"] === "France") { $zone = new WC_Shipping_Zone($z["id"]); break; }
    }
    if (!$zone) { $zone = new WC_Shipping_Zone(); $zone->set_zone_name("France"); echo "  zone created\n"; }
    $zone->set_zone_order(0);
    $zone->set_locations([["code" => "FR", "type" => "country"]]);
    $zone->save();

    // [type, title shown to the customer (delivery time included), former titles, settings].
    // Former titles let a replay rename the existing methods instead of adding new ones.
    // free_shipping (former titles: null) is found by its type alone: its title holds the
    // threshold, so changing the threshold must not add a second free_shipping method.
    $wanted = [
      ["free_shipping", "Colissimo offert (48-72 h, dès " . getenv("FREE_MIN") . " €)", null,
        ["requires" => "min_amount", "min_amount" => getenv("FREE_MIN"), "ignore_discounts" => "no"]],
      ["flat_rate", "Point relais (3-5 jours ouvrés)", ["Point relais"], ["tax_status" => "taxable", "cost" => getenv("RELAY_HT")]],
      ["flat_rate", "Colissimo (48-72 h)", ["Colissimo"], ["tax_status" => "taxable", "cost" => getenv("COLISSIMO_HT")]],
    ];
    global $wpdb;
    foreach ($wanted as $order => [$type, $title, $former, $settings]) {
      $instance = 0;
      foreach ($zone->get_shipping_methods() as $m) {
        if ($m->id === $type && ($former === null || in_array($m->get_title(), array_merge([$title], $former), true))) { $instance = $m->get_instance_id(); break; }
      }
      if (!$instance) { $instance = $zone->add_shipping_method($type); echo "  method $title created\n"; }
      $key = "woocommerce_{$type}_{$instance}_settings";
      update_option($key, array_merge((array) get_option($key, []), ["title" => $title], $settings));
      $wpdb->update("{$wpdb->prefix}woocommerce_shipping_zone_methods",
        ["method_order" => $order, "is_enabled" => 1], ["instance_id" => $instance]);
    }
    WC_Cache_Helper::get_transient_version("shipping", true);
    echo "  zone #", $zone->get_id(), " ", $zone->get_zone_name(), " (", count($zone->get_shipping_methods()), " methods)\n";
  '
}

# --- Payments -----------------------------------------------------------------

setup_bacs() {
  log "Payment: bank transfer (fictitious bank details)"
  wp option update woocommerce_bacs_settings --format=json '{
    "enabled": "yes",
    "title": "Virement bancaire",
    "description": "Effectuez le paiement par virement sur notre compte bancaire. Indiquez le numéro de commande en référence. Votre commande sera expédiée dès réception des fonds.",
    "instructions": "Merci de votre commande. Effectuez le virement en indiquant le numéro de commande en référence : votre commande sera expédiée dès réception des fonds.",
    "account_details": ""
  }' >/dev/null
  wp option update woocommerce_bacs_accounts --format=json '[{
    "account_name": "Vilaine Cycles SAS (société fictive)",
    "account_number": "00000000000",
    "bank_name": "Banque Fictive de Démonstration",
    "sort_code": "00000",
    "iban": "FR00 0000 0000 0000 0000 0000 000 (FICTIF)",
    "bic": "FICTFRPPXXX"
  }]' >/dev/null
}

setup_stripe() {
  log "Payment: Stripe card gateway in test mode"
  if ! wp plugin is-installed woocommerce-gateway-stripe >/dev/null 2>&1; then
    wp plugin install woocommerce-gateway-stripe "${MEM[@]}" >/dev/null
  fi
  wp plugin is-active woocommerce-gateway-stripe >/dev/null 2>&1 \
    || wp plugin activate woocommerce-gateway-stripe "${MEM[@]}" >/dev/null
  wp language plugin install woocommerce-gateway-stripe fr_FR >/dev/null 2>&1 || true

  # Keys come from .env through the cli service environment and are read with
  # getenv() inside PHP: they never appear on a command line, a file or a log.
  docker compose run --rm -T -e STRIPE_TEST_PUBLISHABLE_KEY -e STRIPE_TEST_SECRET_KEY cli wp eval '
    // Count the HTTP calls made to Stripe below (a replay should make none).
    $calls = 0;
    add_action("http_api_debug", function ($r, $ctx, $cls, $args, $url) use (&$calls) {
      if (strpos((string) wp_parse_url($url, PHP_URL_HOST), "stripe.com") !== false) { $calls++; }
    }, 10, 5);
    $pk = (string) getenv("STRIPE_TEST_PUBLISHABLE_KEY");
    $sk = (string) getenv("STRIPE_TEST_SECRET_KEY");
    if (strpos($pk, "pk_test_") !== 0 || !preg_match("/^(sk|rk)_test_/", $sk)) {
      fwrite(STDERR, "STRIPE_TEST_PUBLISHABLE_KEY / STRIPE_TEST_SECRET_KEY missing or not test keys\n"); exit(1);
    }
    $s = array_merge((array) get_option("woocommerce_stripe_settings", []), [
      "enabled" => "yes",
      "testmode" => "yes",
      "title" => "Carte bancaire",
      "description" => "Paiement sécurisé par carte (mode test : aucune carte réelle n’est débitée).",
      "test_publishable_key" => $pk,
      "test_secret_key" => $sk,
      "capture" => "yes",
      // Card only: no wallets (Apple Pay, Google Pay, Link, Amazon Pay) nor local methods.
      "express_checkout" => "no",
      "upe_checkout_experience_accepted_payments" => ["card"],
    ]);
    update_option("woocommerce_stripe_settings", $s);
    echo "  stripe settings saved (test mode, keys read from the environment)\n";

    // With the Payment Method Configurations API, enabled methods live in the
    // Stripe (test) account, not in the database: switch everything but the card off there.
    $pmc = "WC_Stripe_Payment_Method_Configurations";
    if (class_exists($pmc) && $pmc::is_enabled()) {
      // Compare on every ENABLED id, wallets included (apple_pay and google_pay drive
      // is_express_checkout_enabled() through the PMC, whatever express_checkout says).
      // Cached read (20 min, refreshed from Stripe once expired): a replay sends no request.
      $enabled = $pmc::get_upe_enabled_payment_method_ids();
      $extra = array_values(array_diff($enabled, ["card"]));
      if (!$extra && in_array("card", $enabled, true)) {
        echo "  stripe methods: card only (unchanged, no update sent)\n";
      } else {
        $ids = array_values(array_unique(array_merge($pmc::get_upe_available_payment_method_ids(), $enabled, ["card"])));
        $res = $pmc::update_payment_method_configuration(["card"], $ids);
        if (is_wp_error($res)) { fwrite(STDERR, "Stripe payment method configuration update failed: " . $res->get_error_message() . "\n"); exit(1); }
        $after = $pmc::get_upe_enabled_payment_method_ids(true);
        if ($after !== ["card"]) { fwrite(STDERR, "Stripe methods still enabled: " . implode(", ", $after) . "\n"); exit(1); }
        echo "  stripe methods: card only (disabled: ", implode(", ", $extra) ?: "none", ")\n";
      }
    }
    echo "  stripe API calls: $calls\n";
  ' \
    || die "Stripe setup failed (keys are expected in .env as STRIPE_TEST_PUBLISHABLE_KEY and STRIPE_TEST_SECRET_KEY)"
}

# --- Coupon -------------------------------------------------------------------

setup_coupon() {
  log "Coupon BIENVENUE10: -10 % from 80 € of purchase"
  local id args=(--code=bienvenue10 --discount_type=percent --amount=10 --minimum_amount=80
    --description="Bienvenue : -10 % dès 80 € d’achat")
  local ids n
  ids="$(wp wc shop_coupon list "${U[@]}" --code=bienvenue10 --format=json | jq -r '.[].id')"
  n="$(grep -c . <<<"$ids" || true)"
  [ "$n" -le 1 ] || die "$n coupons share the code bienvenue10 (ids: $(tr '\n' ' ' <<<"$ids")): keep one in Marketing > Coupons, then replay"
  id="$ids"
  if [ -z "$id" ]; then
    id="$(wp wc shop_coupon create "${U[@]}" "${args[@]}" --porcelain | tr -d '\r[:space:]')"
    log "  coupon created (#$id)"
  else
    wp wc shop_coupon update "$id" "${U[@]}" "${args[@]}" >/dev/null
    log "  coupon #$id updated"
  fi
}

# --- Legal pages --------------------------------------------------------------

# page_id_by_slug <slug>: id of a non-trashed page with this slug, or empty.
page_id_by_slug() {
  wp post list --post_type=page --name="$1" --post_status=publish,draft,pending,private \
    --field=ID --posts_per_page=1 | tr -d '\r[:space:]'
}

# upsert_page <id-or-empty> <slug> <title> <file>: print the page id.
upsert_page() {
  local id=$1 slug=$2 title=$3 file=$4
  [ -f "$ROOT/scripts/pages/$file" ] || die "missing scripts/pages/$file"
  if [ -z "$id" ]; then
    id="$(wp post create "$PAGES_DIR/$file" --post_type=page --post_status=publish \
      --post_name="$slug" --post_title="$title" --porcelain | tr -d '\r[:space:]')"
    [[ "$id" =~ ^[0-9]+$ ]] || die "page creation failed for $slug"
    log "  page $slug created (#$id)" >&2
  else
    wp post update "$id" "$PAGES_DIR/$file" --post_status=publish \
      --post_name="$slug" --post_title="$title" >/dev/null
    log "  page $slug #$id updated" >&2
  fi
  printf '%s' "$id"
}

setup_pages() {
  log "Legal pages (mentions, CGV, privacy)"
  local id privacy

  id="$(page_id_by_slug mentions-legales)"
  upsert_page "$id" mentions-legales "Mentions légales" mentions-legales.html >/dev/null

  id="$(wp option get woocommerce_terms_page_id 2>/dev/null | tr -d '\r[:space:]' || true)"
  [ "$(wp post get "${id:-0}" --field=post_type 2>/dev/null || true)" = "page" ] \
    && [ "$(wp post get "$id" --field=post_status)" != "trash" ] || id="$(page_id_by_slug conditions-generales-de-vente)"
  id="$(upsert_page "$id" conditions-generales-de-vente "Conditions générales de vente" cgv.html)"
  wp option update woocommerce_terms_page_id "$id" >/dev/null

  # Reuse the privacy page WordPress created at install (no duplicate).
  privacy="$(wp option get wp_page_for_privacy_policy 2>/dev/null | tr -d '\r[:space:]' || true)"
  [ "$(wp post get "${privacy:-0}" --field=post_type 2>/dev/null || true)" = "page" ] \
    && [ "$(wp post get "$privacy" --field=post_status)" != "trash" ] || privacy="$(page_id_by_slug politique-de-confidentialite)"
  [ -n "$privacy" ] || privacy="$(page_id_by_slug privacy-policy)"
  privacy="$(upsert_page "$privacy" politique-de-confidentialite "Politique de confidentialité" confidentialite.html)"
  wp option update wp_page_for_privacy_policy "$privacy" >/dev/null
}

# --- Accounts -----------------------------------------------------------------

setup_accounts() {
  log "Accounts: inactive customer accounts deleted after 36 months (privacy policy)"
  wp option update woocommerce_delete_inactive_accounts --format=json '{"number":36,"unit":"months"}' >/dev/null
}

# --- Checkout: mandatory terms checkbox ---------------------------------------

setup_checkout_terms() {
  log "Checkout: terms block with a mandatory checkbox and a consent text"
  wp eval '
    $id = (int) get_option("woocommerce_checkout_page_id");
    $page = $id ? get_post($id) : null;
    if (!$page) { fwrite(STDERR, "checkout page not found (woocommerce_checkout_page_id)\n"); exit(1); }
    $terms = (int) get_option("woocommerce_terms_page_id");
    $privacy = (int) get_option("wp_page_for_privacy_policy");
    if (!$terms || !$privacy) { fwrite(STDERR, "terms or privacy page not set\n"); exit(1); }
    $text = sprintf(
      "J’ai lu et j’accepte les <a href=\"%s\">conditions générales de vente</a>. Vos données sont traitées selon notre <a href=\"%s\">politique de confidentialité</a>.",
      esc_url(wp_make_link_relative(get_permalink($terms))), esc_url(wp_make_link_relative(get_permalink($privacy)))
    );
    $re = "#<!-- wp:woocommerce/checkout-terms-block(\s+(\{.*?\}))?\s+(/)?-->#s";
    if (!preg_match($re, $page->post_content)) { fwrite(STDERR, "checkout-terms-block not found in the checkout page\n"); exit(1); }
    $content = preg_replace_callback($re, function ($m) use ($text) {
      $attrs = !empty($m[2]) ? (array) json_decode($m[2], true) : [];
      $attrs["checkbox"] = true;
      $attrs["text"] = $text;
      // serialize_block_attributes() escapes <, >, & and -- as the block editor does.
      return "<!-- wp:woocommerce/checkout-terms-block " . serialize_block_attributes($attrs) . " " . (!empty($m[3]) ? "/" : "") . "-->";
    }, $page->post_content);
    if ($content !== $page->post_content) {
      wp_update_post(["ID" => $id, "post_content" => wp_slash($content)]);
      echo "  checkout page #$id updated\n";
    } else {
      echo "  checkout page #$id already has the checkbox and the text\n";
    }
  '
}

require_stack
setup_tax
setup_shipping
setup_bacs
setup_coupon
setup_pages
setup_accounts
setup_checkout_terms
# Last: it calls the Stripe API, so a Stripe failure cannot block the local settings above.
setup_stripe
log "Done: sales settings applied (VAT, shipping, payments, coupon, legal pages, accounts, checkout terms)"
