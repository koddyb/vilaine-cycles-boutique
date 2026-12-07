#!/usr/bin/env bash
# Seed the shop catalogue: 3 categories, 13 products, product images.
# Idempotent: products are found by SKU, categories by slug, images by the
# attachment meta "_vilaine_image_key" (file name); an image is re-imported only when
# its sha256 changed, and the old attachment is deleted. Replaying updates in place.
# Never starts the stack: it must already run (main checkout).
# Usage: scripts/seed-catalogue.sh
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
load_env

IMG_DIR=/scripts/catalogue/images   # ./scripts is mounted read-only in the cli service
# With WooCommerce (and its extensions) active, WP-CLI needs more than its default
# 128M PHP memory limit, even to boot: every call goes through wpm.
MEM=(--exec='ini_set("memory_limit", "512M");')
wpm() { wp "$@" "${MEM[@]}"; }
U=(--user="$WP_ADMIN_USER")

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
}

# --- Images -------------------------------------------------------------------

declare -A MEDIA=() MEDIA_SHA=()   # image key -> attachment id, sha256 of the imported file

load_media() {
  local out k id sha
  out="$(wpm eval 'foreach (get_posts(["post_type" => "attachment", "post_status" => "inherit", "numberposts" => -1, "meta_key" => "_vilaine_image_key", "fields" => "ids"]) as $id) { echo get_post_meta($id, "_vilaine_image_key", true), " ", $id, " ", get_post_meta($id, "_vilaine_image_sha", true) ?: "none", "\n"; }')" \
    || die "cannot list the catalogue images"
  while read -r k id sha; do
    [ -n "${k:-}" ] && { MEDIA[$k]=$id; MEDIA_SHA[$k]=${sha:-none}; }
  done <<<"$out"
}

# PHP run by "wp eval" (one process): sideload the file, set alt text + key + sha,
# then delete the attachment it replaces. Expects $key, $alt, $sha, $old.
IMPORT_PHP='
require_once ABSPATH . "wp-admin/includes/file.php";
require_once ABSPATH . "wp-admin/includes/media.php";
require_once ABSPATH . "wp-admin/includes/image.php";
$src = "/scripts/catalogue/images/" . $key . ".jpg";
$tmp = wp_tempnam($src);
if (!copy($src, $tmp)) { WP_CLI::error("cannot copy " . $src); }
$id = media_handle_sideload(["name" => $key . ".jpg", "tmp_name" => $tmp], 0, null, ["post_title" => $alt]);
if (is_wp_error($id)) { @unlink($tmp); WP_CLI::error($id->get_error_message()); }
update_post_meta($id, "_wp_attachment_image_alt", $alt);
update_post_meta($id, "_vilaine_image_key", $key);
update_post_meta($id, "_vilaine_image_sha", $sha);
if ($old > 0 && $old !== $id) { wp_delete_attachment($old, true); }
echo $id;
'

b64() { printf '%s' "$1" | base64 -w0; }

# media <key> <alt text>: import scripts/catalogue/images/<key>.jpg once; re-import it
# (and delete the previous attachment) only when the file content changed.
media() {
  local key=$1 alt=$2 file sha old vars id
  file="$ROOT/scripts/catalogue/images/$key.jpg"
  [ -f "$file" ] || die "missing image scripts/catalogue/images/$key.jpg"
  sha="$(sha256sum "$file" | cut -d' ' -f1)"
  old=${MEDIA[$key]:-0}
  if [ "$old" != 0 ] && [ "${MEDIA_SHA[$key]}" = "$sha" ]; then
    wpm post meta update "$old" _wp_attachment_image_alt "$alt" >/dev/null || die "alt update failed for $key"
    return 0
  fi
  vars="\$key = base64_decode('$(b64 "$key")'); \$alt = base64_decode('$(b64 "$alt")'); \$sha = '$sha'; \$old = $old;"
  id="$(wpm eval "$vars $IMPORT_PHP" | tr -d '\r[:space:]')" || die "media import failed for $key"
  [[ "$id" =~ ^[0-9]+$ ]] || die "media import failed for $key"
  MEDIA[$key]=$id; MEDIA_SHA[$key]=$sha
  if [ "$old" != 0 ]; then log "  image $key replaced (#$old -> #$id)"; else log "  image $key imported (#$id)"; fi
}

# images_json <key...>: '[{"id":1},{"id":2}]', first key = main image, others = gallery.
images_json() {
  local out="" k
  for k in "$@"; do out+="${out:+,}{\"id\":${MEDIA[$k]}}"; done
  printf '[%s]' "$out"
}

# --- Categories ---------------------------------------------------------------

declare -A CAT=()   # slug -> term id

category() {
  local slug=$1 name=$2 desc=$3 id
  id="$(wpm wc product_cat list --slug="$slug" --field=id "${U[@]}" | tr -d '\r[:space:]')"
  if [ -n "$id" ]; then
    wpm wc product_cat update "$id" --name="$name" --description="$desc" "${U[@]}" >/dev/null
  else
    id="$(wpm wc product_cat create --name="$name" --slug="$slug" --description="$desc" --porcelain "${U[@]}" | tr -d '\r[:space:]')"
    log "  category $slug created (#$id)"
  fi
  CAT[$slug]=$id
}

# --- Products -----------------------------------------------------------------

declare -A PRODUCT=()   # sku -> product id

load_products() {
  local out sku id
  out="$(wpm wc product list --status=any --per_page=100 --fields=sku,id --format=json "${U[@]}" | jq -r '.[] | select(.sku != "") | "\(.sku) \(.id)"')" \
    || die "cannot list products"
  while read -r sku id; do
    [ -n "${sku:-}" ] && PRODUCT[$sku]=$id
  done <<<"$out"
}

# product <sku> <wc product args...>: create, or update the product holding this SKU.
product() {
  local sku=$1 id; shift
  if [ -n "${PRODUCT[$sku]:-}" ]; then
    wpm wc product update "${PRODUCT[$sku]}" --status=publish "$@" "${U[@]}" >/dev/null
    log "  product $sku updated (#${PRODUCT[$sku]})"
  else
    id="$(wpm wc product create --sku="$sku" --status=publish "$@" --porcelain "${U[@]}" | tr -d '\r[:space:]')"
    [[ "$id" =~ ^[0-9]+$ ]] || die "product create failed for $sku"
    PRODUCT[$sku]=$id
    log "  product $sku created (#$id)"
  fi
}

# variation <parent sku> <sku> <price> <stock> <taille> <couleur>
declare -A VARIATION=()   # sku -> variation id (for the current parent)

load_variations() {
  local out sku id
  VARIATION=()
  out="$(wpm wc product_variation list "${PRODUCT[$1]}" --per_page=100 --fields=sku,id --format=json "${U[@]}" | jq -r '.[] | select(.sku != "") | "\(.sku) \(.id)"')" \
    || die "cannot list variations of $1"
  while read -r sku id; do
    [ -n "${sku:-}" ] && VARIATION[$sku]=$id
  done <<<"$out"
}

variation() {
  local parent=${PRODUCT[$1]} sku=$2 price=$3 stock=$4 taille=$5 couleur=$6 id
  local args=(--regular_price="$price" --manage_stock=true --stock_quantity="$stock" --backorders=no
    --attributes="[{\"name\":\"Taille\",\"option\":\"$taille\"},{\"name\":\"Couleur\",\"option\":\"$couleur\"}]")
  if [ -n "${VARIATION[$sku]:-}" ]; then
    wpm wc product_variation update "$parent" "${VARIATION[$sku]}" "${args[@]}" "${U[@]}" >/dev/null
    log "    variation $sku updated (#${VARIATION[$sku]})"
  else
    id="$(wpm wc product_variation create "$parent" --sku="$sku" "${args[@]}" --porcelain "${U[@]}" | tr -d '\r[:space:]')"
    [[ "$id" =~ ^[0-9]+$ ]] || die "variation create failed for $sku"
    log "    variation $sku created (#$id)"
  fi
}

cat_json() { printf '[{"id":%s}]' "${CAT[$1]}"; }
STOCK=(--manage_stock=true --backorders=no)

# ==============================================================================

require_stack

log "Categories"
category velos "Vélos" "Vélos de ville, électriques, VTC, route et enfant."
category accessoires "Accessoires" "Casques, antivols, éclairages, bagagerie et outillage pour rouler en sécurité au quotidien."
category atelier "Atelier" "Forfaits d'entretien et de réparation réalisés dans notre atelier, quai de la Vilaine à Rennes."

log "Images"
load_media
media velo-ville-1 "Vélo de ville noir avec panier en osier, garé contre un mur de briques rouges"
media velo-ville-2 "Vélo de ville noir vu de l'avant, panier en osier et pneus crème"
media vae-1 "Moteur pédalier et batterie d'un vélo à assistance électrique sur un chemin"
media vtc-1 "VTC bleu nuit garé près d'un arceau, antivol orange sur le pédalier"
media vtc-2 "Cycliste sur un chemin forestier en gravier"
media route-1 "Vélo de route noir aux jantes hautes sur fond sombre"
media route-2 "Cycliste en vélo de route dans un virage au pied d'une falaise"
media velo-enfant-1 "Vélo d'enfant rose avec panier en osier et roues stabilisatrices"
media casque-1 "Casque de vélo rouge accroché au cadre d'un vélo"
media antivol-1 "Antivol en U à code fermé sur un arceau rouge, sol enneigé"
media eclairage-1 "Lampe avant de vélo fixée au centre du cintre"
media sacoche-1 "Sacoche double marron fixée sur le porte-bagages arrière d'un vélo"
media pompe-1 "Pompe haute pression avec manomètre tenue en main"
media atelier-revision-essentielle-1 "Mécanicien qui règle un vélo devant un panneau d'outils"
media atelier-revision-complete-1 "Établi d'atelier vélo avec outils rangés au mur"
media atelier-crevaison-1 "Mécanicien qui démonte un pneu de vélo"

log "Products"
load_products

# --- Vélos ---
product VC-VILLE-001 --name="Vélo de ville Quai Saint-Cyr" --type=simple --featured=true \
  --regular_price=649.00 "${STOCK[@]}" --stock_quantity=6 \
  --categories="$(cat_json velos)" --images="$(images_json velo-ville-1 velo-ville-2)" \
  --short_description="<p>Le vélo de ville confortable pour vos trajets quotidiens dans Rennes : cadre col de cygne, 7 vitesses et panier en osier inclus.</p>" \
  --description="<p>Pensé pour circuler sereinement des quais de la Vilaine jusqu'au campus, le Quai Saint-Cyr vous accompagne chaque jour sans vous fatiguer.</p>
<ul><li>Cadre col de cygne en acier, facile à enjamber</li><li>Moyeu à 7 vitesses intégrées, peu d'entretien</li><li>Garde-boue, porte-bagages, béquille et panier en osier fournis</li><li>Éclairage à dynamo dans le moyeu avant</li></ul>"

product VC-VAE-001 --name="Vélo électrique Thabor E-500" --type=simple --featured=true \
  --regular_price=2199.00 --sale_price=1899.00 \
  --date_on_sale_from=2026-12-01T00:00:00 --date_on_sale_to=2026-12-31T23:59:59 \
  "${STOCK[@]}" --stock_quantity=4 \
  --categories="$(cat_json velos)" --images="$(images_json vae-1)" \
  --short_description="<p>Assistance électrique douce et autonomie confortable pour avaler les côtes rennaises.</p>" \
  --description="<p>Le Thabor E-500 vous fait oublier les montées et le vent de face. Son moteur pédalier dose l'assistance selon votre effort.</p>
<ul><li>Moteur central 250 W, 5 niveaux d'assistance</li><li>Batterie 500 Wh amovible, jusqu'à 90 km d'autonomie selon le parcours</li><li>Freins à disque hydrauliques</li><li>Porte-bagages et éclairage intégrés</li></ul>"

product VC-VTC-001 --name="VTC Prévalaye" --type=variable --featured=true \
  --manage_stock=false \
  --categories="$(cat_json velos)" --images="$(images_json vtc-1 vtc-2)" \
  --attributes='[{"name":"Taille","position":0,"visible":true,"variation":true,"options":["S","M","L"]},{"name":"Couleur","position":1,"visible":true,"variation":true,"options":["Noir","Bleu nuit"]}]' \
  --default_attributes='[{"name":"Taille","option":"M"},{"name":"Couleur","option":"Noir"}]' \
  --short_description="<p>Le VTC polyvalent pour passer de la ville aux chemins de la Prévalaye. Choisissez votre taille et votre couleur.</p>" \
  --description="<p>Robuste et léger, le VTC Prévalaye vous emmène du centre-ville aux berges et aux chemins stabilisés du week-end.</p>
<ul><li>Cadre aluminium, fourche rigide et guidon droit</li><li>Transmission 1 × 10 vitesses et freins à disque hydrauliques</li><li>Pneus mixtes 650 × 47 mm à flancs crème</li><li>Tailles : S (1,55 à 1,68 m), M (1,68 à 1,80 m), L (1,80 à 1,92 m)</li></ul>"
load_variations VC-VTC-001
variation VC-VTC-001 VC-VTC-001-S-NOIR 799.00 3 S "Noir"
variation VC-VTC-001 VC-VTC-001-M-NOIR 799.00 5 M "Noir"
variation VC-VTC-001 VC-VTC-001-M-BLEU 819.00 2 M "Bleu nuit"
variation VC-VTC-001 VC-VTC-001-L-BLEU 829.00 4 L "Bleu nuit"

product VC-ROUTE-001 --name="Vélo de route Vilaine Sprint" --type=simple \
  --regular_price=1290.00 "${STOCK[@]}" --stock_quantity=3 \
  --categories="$(cat_json velos)" --images="$(images_json route-1 route-2)" \
  --short_description="<p>Un vélo de route léger et réactif pour vos sorties sportives sur les routes d'Ille-et-Vilaine.</p>" \
  --description="<p>Le Vilaine Sprint conjugue rendement et confort pour les sorties longues comme pour l'entraînement.</p>
<ul><li>Cadre aluminium et fourche carbone, 9,2 kg en taille M</li><li>Transmission 2 × 11 vitesses</li><li>Jantes hautes en aluminium et freins sur jante double pivot</li><li>Pneus 700 × 25 mm</li></ul>"

product VC-ENF-001 --name="Vélo enfant 16 pouces Petit Mail" --type=simple \
  --regular_price=279.00 "${STOCK[@]}" --stock_quantity=0 \
  --categories="$(cat_json velos)" --images="$(images_json velo-enfant-1)" \
  --short_description="<p>Le vélo des 4 à 6 ans pour apprendre à rouler en confiance, avec roues stabilisatrices amovibles.</p>" \
  --description="<p>Léger et maniable, le Petit Mail accompagne vos enfants de leurs premiers tours de quartier jusqu'aux balades en famille.</p>
<ul><li>Roues 16 pouces à pneus crème, cadre acier abaissé</li><li>Une vitesse, leviers de frein adaptés aux petites mains</li><li>Roues stabilisatrices amovibles</li><li>Panier en osier, porte-bagages et garde-boue fournis</li></ul>"

# --- Accessoires ---
product AC-CASQ-001 --name="Casque urbain Cesson" --type=simple \
  --regular_price=69.90 "${STOCK[@]}" --stock_quantity=15 \
  --categories="$(cat_json accessoires)" --images="$(images_json casque-1)" \
  --short_description="<p>Un casque urbain léger et bien ventilé, rouge brillant pour être vu, pour tous vos trajets en ville.</p>" \
  --description="<p>Le casque Cesson vous protège au quotidien sans sacrifier le style.</p>
<ul><li>Conforme à la norme EN 1078</li><li>Coque moulée et aérations protégées par un filet anti-insectes</li><li>Taille unique, ajustable par molette</li><li>Sangles réglables et mousses amovibles lavables</li></ul>"

product AC-ANTI-001 --name="Antivol en U à code" --type=simple \
  --regular_price=49.90 "${STOCK[@]}" --stock_quantity=20 \
  --categories="$(cat_json accessoires)" --images="$(images_json antivol-1)" \
  --short_description="<p>Un antivol en U en acier trempé, à combinaison : plus besoin de clé pour attacher votre vélo en ville.</p>" \
  --description="<p>Attachez le cadre et une roue à un point fixe : c'est le meilleur réflexe contre le vol.</p>
<ul><li>Anse en acier trempé de 14 mm</li><li>Serrure à code à 4 chiffres, combinaison personnalisable</li><li>Support de fixation sur le cadre inclus</li></ul>"

product AC-ECL-001 --name="Kit d'éclairage USB avant et arrière" --type=simple \
  --regular_price=34.90 "${STOCK[@]}" --stock_quantity=25 \
  --categories="$(cat_json accessoires)" --images="$(images_json eclairage-1)" \
  --short_description="<p>Une lampe avant et un feu arrière rechargeables pour voir et être vu, de jour comme de nuit.</p>" \
  --description="<p>Indispensable pour vos trajets d'hiver, ce kit se fixe sans outil sur le cintre et la tige de selle.</p>
<ul><li>Lampe avant 400 lumens, lampe arrière 30 lumens</li><li>Batteries rechargeables par USB-C, jusqu'à 6 heures d'autonomie</li><li>Modes fixe et clignotant</li></ul>"

product AC-SAC-001 --name="Sacoche de porte-bagages double" --type=simple \
  --regular_price=59.00 "${STOCK[@]}" --stock_quantity=10 \
  --categories="$(cat_json accessoires)" --images="$(images_json sacoche-1)" \
  --short_description="<p>Une sacoche double de 24 litres en toile enduite pour transporter vos courses ou vos affaires à vélo.</p>" \
  --description="<p>Ses deux poches latérales se posent à cheval sur le porte-bagages et équilibrent la charge.</p>
<ul><li>Volume total de 24 litres, rabats à boucles</li><li>Toile enduite déperlante, housse de pluie fournie pour les averses bretonnes</li><li>Poches extérieures pour vos petits objets</li><li>Bandes réfléchissantes sur les côtés</li></ul>"

product AC-POMP-001 --name="Pompe haute pression avec manomètre" --type=simple \
  --regular_price=29.90 "${STOCK[@]}" --stock_quantity=12 \
  --categories="$(cat_json accessoires)" --images="$(images_json pompe-1)" \
  --short_description="<p>Une pompe à main haute pression avec manomètre, pour régler précisément vos suspensions et vos pneus.</p>" \
  --description="<p>Gonflez à la bonne pression : vous gagnerez en confort, en rendement et en sécurité. Idéale pour les fourches et amortisseurs à air.</p>
<ul><li>Manomètre à aiguille jusqu'à 20 bars</li><li>Flexible tressé et embout Schrader, adaptateur Presta fourni</li><li>Corps en aluminium, 210 g</li></ul>"

# --- Atelier (virtual service packages; stock managed like the other products) ---
product AT-REV-ESS --name="Forfait révision essentielle" --type=simple --virtual=true \
  --regular_price=49.00 "${STOCK[@]}" --stock_quantity=20 \
  --categories="$(cat_json atelier)" --images="$(images_json atelier-revision-essentielle-1)" \
  --short_description="<p>Le contrôle de base de votre vélo : freins, vitesses, pression et serrages.</p>" \
  --description="<p>Idéal une fois par an ou avant la reprise, ce forfait remet votre vélo en état de rouler en toute sécurité.</p>
<ul><li>Réglage des freins et du dérailleur</li><li>Contrôle des serrages et de la direction</li><li>Graissage de la chaîne et gonflage</li><li>Diagnostic écrit de l'état des pièces d'usure</li></ul>
<p>Pièces non comprises.</p>"

product AT-REV-COMP --name="Forfait révision complète" --type=simple --virtual=true \
  --regular_price=99.00 "${STOCK[@]}" --stock_quantity=10 \
  --categories="$(cat_json atelier)" --images="$(images_json atelier-revision-complete-1)" \
  --short_description="<p>Une révision en profondeur : démontage, nettoyage et réglages complets de votre vélo.</p>" \
  --description="<p>Pour un vélo très utilisé ou qui a passé l'hiver dehors, la révision complète lui redonne une seconde jeunesse.</p>
<ul><li>Tout le contenu de la révision essentielle</li><li>Nettoyage et dégraissage de la transmission</li><li>Dévoilage des roues et réglage des moyeux</li><li>Contrôle et graissage du jeu de direction et du boîtier de pédalier</li></ul>
<p>Pièces non comprises.</p>"

product AT-CREV --name="Forfait réparation de crevaison" --type=simple --virtual=true \
  --regular_price=15.00 "${STOCK[@]}" --stock_quantity=30 \
  --categories="$(cat_json atelier)" --images="$(images_json atelier-crevaison-1)" \
  --short_description="<p>La réparation d'une crevaison sur une roue, avant ou arrière, chambre à air comprise.</p>" \
  --description="<p>Le forfait couvre le remplacement de la chambre à air d'une roue.</p>
<ul><li>Démontage et remontage de la roue</li><li>Chambre à air neuve fournie</li><li>Contrôle du pneu et de la jante</li></ul>"

log "Rental setup: demonstration half-day/day rates and the rental page"
wpm eval '
$rates = [
  "VC-VILLE-001" => ["20.00", "150.00"],
  "VC-VTC-001" => ["25.00", "250.00"],
  "VC-VAE-001" => ["40.00", "500.00"],
  "VC-ROUTE-001" => ["35.00", "400.00"],
  "VC-ENF-001" => ["15.00", "100.00"],
];
foreach ($rates as $sku => [$day_rate, $deposit]) {
  $id = wc_get_product_id_by_sku($sku);
  if (!$id) { WP_CLI::error("rental product not found for SKU " . $sku); }
  update_post_meta($id, "_vilaine_rental_enabled", "yes");
  update_post_meta($id, "_vilaine_rental_day_rate", $day_rate);
  update_post_meta($id, "_vilaine_rental_deposit", $deposit);
  echo "  rental enabled for " . $sku . " (" . $day_rate . " / day, " . $deposit . " deposit)\n";
}

$page_id = (int) get_option("vilaine_rentals_page_id");
$page = $page_id ? get_post($page_id) : null;
if (!$page || "trash" === $page->post_status) {
  $candidate = get_page_by_path("location");
  $page = $candidate && has_shortcode($candidate->post_content, "vilaine_rentals") ? $candidate : null;
}
$page_data = [
  "post_type" => "page",
  "post_status" => "publish",
  "post_title" => "Location de vélos",
  "post_name" => "location",
  "post_content" => "[vilaine_rentals]",
];
if ($page) { $page_data["ID"] = $page->ID; }
$page_id = wp_insert_post($page_data, true);
if (is_wp_error($page_id)) { WP_CLI::error($page_id->get_error_message()); }
update_option("vilaine_rentals_page_id", (int) $page_id);
echo "  rental page ready: " . get_permalink($page_id) . "\n";
'

log "Done: ${#PRODUCT[@]} products in 3 categories, including bicycle rentals"
