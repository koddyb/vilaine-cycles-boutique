#!/usr/bin/env bash
# Brand the shop with the block child theme "vilaine-cycles" (theme/):
# logo and site icon imported as media, WooCommerce e-mail colors from the
# charte (charte/README.md), then the block theme is activated.
# Page titles (Boutique, Panier, Commande, Mon compte) are set by scripts/setup-pages.sh.
# Idempotent: images are found by the attachment meta "_vilaine_theme_asset"
# (logo, icone) and re-imported only when their sha256 changed (the old
# attachment is deleted); options are overwritten with the same values.
# Never starts the stack: it must already run (main checkout) with theme/
# mounted as wp-content/themes/vilaine-cycles.
# Usage: scripts/setup-theme.sh
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
load_env

THEME=vilaine-cycles
THEME_DIR=/var/www/html/wp-content/themes/$THEME   # theme/ in the container
# With WooCommerce active, WP-CLI needs more than its default 128M PHP memory limit.
MEM=(--exec='ini_set("memory_limit", "512M");')
wpm() { wp "$@" "${MEM[@]}"; }

# Charte colors (charte/README.md).
INK="#1e3a4c"     # slate blue: text, e-mail header
PAPER="#faf8f4"   # off-white: page background
WHITE="#ffffff"   # e-mail body

# --- Preconditions ------------------------------------------------------------

require_stack() {
  local running s
  running="$(docker compose ps --status running --services 2>/dev/null || true)"
  for s in db wordpress; do
    grep -qx "$s" <<<"$running" \
      || die "service '$s' is not running. Start the main stack first (docker compose up -d in the main checkout); this script never starts or recreates it."
  done
  wpm core is-installed >/dev/null 2>&1 || die "WordPress is not installed: run scripts/install.sh first"
  wpm plugin is-active woocommerce >/dev/null 2>&1 || die "WooCommerce is not active: run scripts/install.sh first"
  # The block theme must be the one mounted (theme/), not the classic Frontend/.
  [ "$(wpm eval "echo file_exists('$THEME_DIR/parts/header.html') && file_exists('$THEME_DIR/templates/front-page.html') ? 'yes' : 'no';" | tr -d '\r[:space:]')" = "yes" ] \
    || die "$THEME_DIR is not the block theme: docker-compose.yml must mount ./theme there"
  if ! wpm theme is-installed twentytwentyfive >/dev/null 2>&1; then
    log "Parent theme twentytwentyfive missing: installing it"
    wpm theme install twentytwentyfive >/dev/null
  fi
}

# --- Logo and site icon -------------------------------------------------------

declare -A MEDIA=() MEDIA_SHA=()   # asset key -> attachment id, sha256 of the imported file

load_media() {
  local out k id sha
  out="$(wpm eval 'foreach (get_posts(["post_type" => "attachment", "post_status" => "inherit", "numberposts" => -1, "meta_key" => "_vilaine_theme_asset", "fields" => "ids"]) as $id) { echo get_post_meta($id, "_vilaine_theme_asset", true), " ", $id, " ", get_post_meta($id, "_vilaine_theme_asset_sha", true) ?: "none", "\n"; }')" \
    || die "cannot list the theme images"
  while read -r k id sha; do
    [ -z "${k:-}" ] || { MEDIA[$k]=$id; MEDIA_SHA[$k]=${sha:-none}; }
  done <<<"$out"
}

# PHP run by "wp eval": sideload the PNG, set alt text, key and sha, then delete
# the attachment it replaces. Expects $key, $alt, $sha, $old, $dir.
IMPORT_PHP='
require_once ABSPATH . "wp-admin/includes/file.php";
require_once ABSPATH . "wp-admin/includes/media.php";
require_once ABSPATH . "wp-admin/includes/image.php";
$src = $dir . "/assets/images/" . $key . ".png";
$tmp = wp_tempnam($src);
if (!copy($src, $tmp)) { WP_CLI::error("cannot copy " . $src); }
$id = media_handle_sideload(["name" => "vilaine-cycles-" . $key . ".png", "tmp_name" => $tmp], 0, null, ["post_title" => $alt]);
if (is_wp_error($id)) { @unlink($tmp); WP_CLI::error($id->get_error_message()); }
update_post_meta($id, "_wp_attachment_image_alt", $alt);
update_post_meta($id, "_vilaine_theme_asset", $key);
update_post_meta($id, "_vilaine_theme_asset_sha", $sha);
if ($old > 0 && $old !== $id) { wp_delete_attachment($old, true); }
echo $id;
'

b64() { printf '%s' "$1" | base64 -w0; }

# media <key> <alt text>: import theme/assets/images/<key>.png once; re-import
# it (and delete the previous attachment) only when the file content changed.
media() {
  local key=$1 alt=$2 file sha old vars id
  file="$ROOT/theme/assets/images/$key.png"
  [ -f "$file" ] || die "missing image theme/assets/images/$key.png"
  sha="$(sha256sum "$file" | cut -d' ' -f1)"
  old=${MEDIA[$key]:-0}
  if [ "$old" != 0 ] && [ "${MEDIA_SHA[$key]}" = "$sha" ]; then
    wpm post meta update "$old" _wp_attachment_image_alt "$alt" >/dev/null || die "alt update failed for $key"
    log "  image $key up to date (#$old)"
    return 0
  fi
  vars="\$key = base64_decode('$(b64 "$key")'); \$alt = base64_decode('$(b64 "$alt")'); \$sha = '$sha'; \$old = $old; \$dir = '$THEME_DIR';"
  id="$(wpm eval "$vars $IMPORT_PHP" | tr -d '\r[:space:]')" || die "media import failed for $key"
  [[ "$id" =~ ^[0-9]+$ ]] || die "media import failed for $key"
  MEDIA[$key]=$id; MEDIA_SHA[$key]=$sha
  if [ "$old" != 0 ]; then log "  image $key replaced (#$old -> #$id)"; else log "  image $key imported (#$id)"; fi
}

setup_identity() {
  log "Logo and site icon"
  load_media
  media logo "Vilaine Cycles, magasin de vélos à Rennes"
  media icone "Vilaine Cycles"
  # custom_logo is a theme mod of the child theme; site_logo is the option the
  # Site Logo block reads first. Both point to the same attachment.
  wpm eval "
    \$logo = ${MEDIA[logo]}; \$icon = ${MEDIA[icone]};
    \$mods = (array) get_option('theme_mods_$THEME', []);
    \$mods['custom_logo'] = \$logo;
    update_option('theme_mods_$THEME', \$mods);
    update_option('site_logo', \$logo);
    update_option('site_icon', \$icon);
    echo '  custom_logo and site_logo = #' . \$logo . ', site_icon = #' . \$icon . PHP_EOL;
  "
}

# --- WooCommerce e-mails ------------------------------------------------------

setup_emails() {
  log "WooCommerce e-mails: charte colors and logo in the header"
  wpm option update woocommerce_email_base_color "$INK" >/dev/null
  wpm option update woocommerce_email_background_color "$PAPER" >/dev/null
  wpm option update woocommerce_email_body_background_color "$WHITE" >/dev/null
  wpm option update woocommerce_email_text_color "$INK" >/dev/null
  wpm option update woocommerce_email_footer_text_color "$INK" >/dev/null
  wpm eval "update_option('woocommerce_email_header_image', esc_url_raw(wp_get_attachment_url(${MEDIA[logo]})));
    echo '  header image = ', get_option('woocommerce_email_header_image'), PHP_EOL;"
}

# --- Theme --------------------------------------------------------------------

activate_theme() {
  log "Theme: activate the block theme $THEME (parent twentytwentyfive)"
  if [ "$(wpm theme list --status=active --field=name | tr -d '\r[:space:]')" = "$THEME" ]; then
    log "  $THEME already active"
  else
    wpm theme activate "$THEME" >/dev/null
    log "  $THEME activated"
  fi
  # Templates edited in the Site Editor are stored in the database and override theme/: warn only.
  local n
  n="$(wpm eval "
    \$q = new WP_Query(['post_type' => ['wp_template', 'wp_template_part'], 'post_status' => 'any', 'posts_per_page' => -1, 'fields' => 'ids',
      'tax_query' => [['taxonomy' => 'wp_theme', 'field' => 'name', 'terms' => '$THEME']]]);
    echo count(\$q->posts);" | tr -d '\r[:space:]')"
  [ "${n:-0}" = 0 ] || log "  WARNING: $n template(s) edited in the Site Editor override theme/ (Appearance > Editor > Templates to reset)"
}

require_stack
setup_identity
setup_emails
activate_theme
log "Done: logo, site icon, e-mail colors and block theme $THEME applied"
