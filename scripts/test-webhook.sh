#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
load_env

docker compose ps --status running --services | grep -qx wordpress \
  || die "Start the installed WordPress stack before creating a test order"

docker compose run --rm -T cli wp eval '
$products = wc_get_products(array("status" => "publish", "limit" => 1, "stock_status" => "instock"));
if (!$products) { WP_CLI::error("No in-stock product is available for the test order"); }
$order = wc_create_order(array("status" => "pending"));
if (is_wp_error($order)) { WP_CLI::error($order->get_error_message()); }
$order->add_product($products[0], 1);
$order->set_payment_method("bacs");
$order->set_billing_first_name("Client");
$order->set_billing_last_name("Test Webhook");
$order->set_billing_address_1("1 rue de Test");
$order->set_billing_city("Rennes");
$order->set_billing_postcode("35000");
$order->set_billing_country("FR");
$order->set_billing_email("webhook-test@example.test");
$order->calculate_totals();
$order->save();
WP_CLI::success("Test order #" . $order->get_id() . " created. Check the webhook receiver output.");
' --user="$WP_ADMIN_USER"
