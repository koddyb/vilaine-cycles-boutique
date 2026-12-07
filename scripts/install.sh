#!/usr/bin/env bash
# First install of the shop on an empty stack. Idempotent: safe to run again.
# Usage: scripts/install.sh
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
load_env
start_stack

if wp core is-installed >/dev/null 2>&1; then
  log "WordPress already installed: core install skipped"
else
  log "Installing WordPress (fr_FR)"
  docker compose run --rm -T \
    -e WP_URL -e WP_TITLE -e WP_ADMIN_USER -e WP_ADMIN_PASSWORD -e WP_ADMIN_EMAIL \
    cli sh -c 'wp core install --url="$WP_URL" --title="$WP_TITLE" \
      --admin_user="$WP_ADMIN_USER" --admin_password="$WP_ADMIN_PASSWORD" \
      --admin_email="$WP_ADMIN_EMAIL" --locale=fr_FR --skip-email'
fi

log "Language, plugins and theme"
wp language core install fr_FR --activate
wp plugin install woocommerce create-block-theme --activate
wp language plugin install woocommerce fr_FR || true
# Parent of the future block child theme (theme/, T-007): installed, not activated.
wp theme is-installed twentytwentyfive || wp theme install twentytwentyfive
# Active theme: the contributor's classic theme (Frontend/).
wp theme activate vilaine-cycles-classique
wp plugin delete hello akismet >/dev/null 2>&1 || true

log "Site settings"
wp option update blogdescription "Vélos, réparation et conseils à Rennes"
wp option update timezone_string "Europe/Paris"
wp option update date_format "j F Y"
wp rewrite structure '/%postname%/' --hard

log "WooCommerce base settings (France, EUR, prices entered tax included)"
wp option update woocommerce_store_address "12 quai de la Vilaine"
wp option update woocommerce_store_city "Rennes"
wp option update woocommerce_store_postcode "35000"
wp option update woocommerce_default_country "FR:35"
wp option update woocommerce_allowed_countries "specific"
wp option update woocommerce_specific_allowed_countries '["FR"]' --format=json
wp option update woocommerce_ship_to_countries ""
wp option update woocommerce_currency "EUR"
wp option update woocommerce_currency_pos "right_space"
wp option update woocommerce_price_thousand_sep " "
wp option update woocommerce_price_decimal_sep ","
wp option update woocommerce_price_num_decimals 2
wp option update woocommerce_calc_taxes "yes"
wp option update woocommerce_prices_include_tax "yes"
wp option update woocommerce_tax_display_shop "incl"
wp option update woocommerce_tax_display_cart "incl"
wp option update woocommerce_manage_stock "yes"
wp option update woocommerce_weight_unit "kg"
wp option update woocommerce_dimension_unit "cm"
wp option update woocommerce_coming_soon "no"
wp option update woocommerce_onboarding_profile '{"skipped":true}' --format=json
wp option update woocommerce_email_from_name "Vilaine Cycles"
wp option update woocommerce_email_from_address "$WP_ADMIN_EMAIL"
wp wc tool run install_pages --user="$WP_ADMIN_USER" >/dev/null 2>&1 || true

log "Done: shop http://localhost:${WP_PORT:-8080}  admin /wp-admin (user $WP_ADMIN_USER)  mails http://localhost:${MAILPIT_PORT:-8025}"
