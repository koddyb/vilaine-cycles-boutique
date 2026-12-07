#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
load_env

[ -n "${VILAINE_WC_WEBHOOK_SECRET:-}" ] || die "VILAINE_WC_WEBHOOK_SECRET is empty; run scripts/init-env.sh"
docker compose ps --status running --services | grep -qx wordpress \
  || die "Start the installed WordPress stack before configuring its webhook"

docker compose run --rm -T -e VILAINE_WC_WEBHOOK_SECRET cli wp --user="$WP_ADMIN_USER" eval '
if (!class_exists("WC_Webhook")) { WP_CLI::error("WooCommerce webhooks are unavailable"); }
$ids = WC_Data_Store::load("webhook")->get_webhooks_ids("");
$hook = null;
foreach ($ids as $id) {
  $candidate = wc_get_webhook($id);
  if ($candidate && "Vilaine local order created" === $candidate->get_name()) { $hook = $candidate; break; }
}
if (!$hook) { $hook = new WC_Webhook(); }
$hook->set_name("Vilaine local order created");
$hook->set_topic("order.created");
$hook->set_delivery_url("http://host.docker.internal:8765/");
$hook->set_secret(getenv("VILAINE_WC_WEBHOOK_SECRET"));
$hook->set_api_version("wp_api_v3");
$hook->set_status("active");
$hook->set_user_id(get_current_user_id());
$id = $hook->save();
if (!$id) { WP_CLI::error("WooCommerce did not save the webhook"); }
WP_CLI::success("Order-created webhook configured (ID " . $id . ").");
'
