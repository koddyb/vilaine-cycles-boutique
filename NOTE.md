# Note de cadrage — Vilaine Cycles

> Deux pages au plus. Notre raisonnement, pas des définitions recopiées.

## 1. Ce qu'un CMS fait à notre place

Avec Strapi + Flutter, chaque règle de commerce était à modéliser, coder et tester. Avec WooCommerce, le commerce existe déjà : nous le réglons.

| Fourni par WordPress / WooCommerce | Ce que nous codions ou configurions avec Strapi + Flutter |
|---|---|
| Admin prête, rôles Gestionnaire de boutique et Client | Panneau Strapi à personnaliser, permissions route par route |
| Comptes clients, connexion, mot de passe oublié, « Mon compte » | Écrans Flutter de connexion, gestion du jeton |
| Médiathèque avec redimensionnement automatique des images | Upload Strapi, puis tailles et cache d'images côté application |
| Pages éditables en blocs (gabarits du thème actif en PHP) | Écrans codés en widgets, republiés à chaque changement |
| Produits simples et variables (taille de cadre), stock par variation | Content-types produit/variation, relations et calcul du stock à écrire |
| TVA, zones et tarifs de livraison, seuil de gratuité, codes promo | Logique de calcul du panier à implémenter et tester nous-mêmes |
| Tunnel de commande, passerelles (virement, Stripe test) | Intégration du SDK de paiement et des webhooks à la main |
| Commandes, statuts, remboursements, e-mails transactionnels | Modèle commande, machine à états et envoi d'e-mails à construire |
| API REST (`/wc/v3` authentifiée, `/wc/store/v1` publique) | API générée par Strapi, mais endpoints métier (panier, checkout) à écrire |

**Limite 1 — on hérite d'un modèle qui n'est pas le nôtre.** Beaucoup de données sont des paires clé/valeur (`wp_postmeta`, options sérialisées). Un besoin hors modèle (réserver un essai de vélo, gérer l'atelier) demande une extension ou du PHP greffé sur des hooks, et une requête simple devient une jointure sur des métadonnées.

**Limite 2 — la configuration vit en base, pas dans le code.** Un clic dans l'admin n'est pas tracé par Git. Nous compensons par des scripts WP-CLI rejouables, mais c'est une discipline : avec Strapi, le schéma était du code versionné par construction.

## 2. Le modèle de données d'un commerce

```mermaid
erDiagram
    CATEGORIE ||--o{ CATEGORIE : "parent de"
    CATEGORIE }o--o{ PRODUIT : "classe"
    ATTRIBUT }o--o{ PRODUIT : "décrit (taille)"
    PRODUIT ||--o{ VARIATION : "décliné en"
    ATTRIBUT ||--o{ VARIATION : "fixe la valeur de"
    CLIENT ||--o| PANIER : "remplit"
    PANIER }o--o{ VARIATION : "contient"
    PANIER }o--o{ PRODUIT : "contient"
    CLIENT |o--o{ COMMANDE : "passe (ou invité)"
    COMMANDE ||--|{ LIGNE_COMMANDE : "se compose de"
    LIGNE_COMMANDE }o--|| PRODUIT : "porte sur"
    LIGNE_COMMANDE }o--o| VARIATION : "précise"
    TAXE ||--o{ LIGNE_COMMANDE : "s'applique à"
    MODE_LIVRAISON ||--o{ COMMANDE : "achemine"
    COMMANDE ||--o{ PAIEMENT : "est réglée par"
    CODE_PROMO }o--o{ COMMANDE : "réduit"
```

Une commande peut exister sans compte (invité) et avoir plusieurs paiements (tentative échouée puis réussie, remboursement).

| Objet | Où c'est stocké dans WordPress (vérifié sur notre stack) |
|---|---|
| Produit | `wp_posts` (`post_type = product`) + `wp_postmeta` (prix, stock, SKU) ; index `wp_wc_product_meta_lookup` |
| Variation | `wp_posts` (`post_type = product_variation`, `post_parent` = produit) + `wp_postmeta` (`attribute_pa_*`) |
| Catégorie | `wp_terms` + `wp_term_taxonomy` (`product_cat`) + `wp_term_relationships` ; index `wp_wc_category_lookup` |
| Attribut | définition dans `wp_woocommerce_attribute_taxonomies`, valeurs dans `wp_terms` / `wp_term_taxonomy` (`pa_<nom>`) ; index `wp_wc_product_attributes_lookup` |
| Client | `wp_users` + `wp_usermeta` (adresses `billing_*`, `shipping_*`) ; `wp_wc_customer_lookup` (clients connectés **et** invités) |
| Panier | `wp_woocommerce_sessions` (session sérialisée) ; panier persistant dans `wp_usermeta` ; stock réservé dans `wp_wc_reserved_stock` |
| Commande | HPOS actif : `wp_wc_orders`, `wp_wc_orders_meta`, `wp_wc_order_addresses`, `wp_wc_order_operational_data` ; `wp_posts` ne garde qu'un `shop_order_placehold` |
| Ligne de commande | `wp_woocommerce_order_items` (types `line_item`, `shipping`, `tax`, `coupon`, `fee`) + `wp_woocommerce_order_itemmeta` |
| Taxe | `wp_woocommerce_tax_rates` + `wp_woocommerce_tax_rate_locations` ; classes dans `wp_wc_tax_rate_classes` |
| Mode de livraison | `wp_woocommerce_shipping_zones`, `wp_woocommerce_shipping_zone_locations`, `wp_woocommerce_shipping_zone_methods` ; tarifs dans `wp_options` (`woocommerce_<méthode>_<instance>_settings`) |
| Paiement | réglages dans `wp_options` (`woocommerce_<passerelle>_settings`, ordre dans `woocommerce_gateway_order`) ; sur la commande : `payment_method`, `transaction_id` dans `wp_wc_orders` |
| Code promo | `wp_posts` (`post_type = shop_coupon`) + `wp_postmeta` ; usages dans `wp_wc_order_coupon_lookup` |

Vérifié en lecture seule le 6/12/2026 : `woocommerce_custom_orders_table_enabled` → `yes` (HPOS) ; `SHOW TABLES` → 36 tables WooCommerce, dont celles ci-dessus. Les taxonomies `pa_*` et réglages de passerelles apparaîtront au premier enregistrement.

## 3. Le cycle de vie d'une commande

```mermaid
stateDiagram-v2
    [*] --> brouillon : panier → page de commande
    brouillon --> attente_paiement : client valide
    attente_paiement --> en_cours : Stripe confirme
    attente_paiement --> en_attente : virement choisi
    attente_paiement --> echouee : Stripe refuse
    attente_paiement --> annulee : délai 60 min ou client
    echouee --> attente_paiement : client réessaie
    en_attente --> en_cours : marchand reçoit le virement
    en_attente --> annulee : marchand
    echouee --> annulee : client ou marchand
    en_cours --> terminee : marchand expédie
    en_cours --> remboursee : marchand rembourse
    terminee --> remboursee : marchand rembourse
    state "Brouillon de checkout" as brouillon
    state "En attente de paiement" as attente_paiement
    state "En attente" as en_attente
    state "En cours" as en_cours
    state "Terminée" as terminee
    state "Annulée" as annulee
    state "Remboursée" as remboursee
    state "Échouée" as echouee
```

| Statut | Qui le déclenche | Effet sur le stock |
|---|---|---|
| Brouillon de checkout | le client ouvre la page de commande (bloc Checkout) | aucun effet sur le stock |
| En attente de paiement | le client valide ; la passerelle n'a pas répondu | stock **réservé** 60 min (`woocommerce_hold_stock_minutes`) dans `wp_wc_reserved_stock`, pas encore déduit ; annulation automatique ensuite |
| En attente | le client choisit le virement | stock **réduit** : le vélo est mis de côté jusqu'à réception des fonds |
| En cours | Stripe (test) confirme le paiement, ou le marchand valide le virement | stock **réduit** (une seule fois, même si l'on passe par « en attente ») |
| Terminée | le marchand, à l'expédition ou au retrait | aucun |
| Annulée | le client (commande impayée), le marchand ou le délai | stock **réintégré** s'il avait été réduit |
| Remboursée | le marchand (remboursement Stripe via l'admin) | réintégration **au choix** du marchand (case « réintégrer les articles ») |
| Échouée | Stripe refuse la carte | aucune réduction ; le client peut réessayer |

Pour un vendeur de vélos, un modèle unique vendu deux fois est le vrai risque : réservation dès la validation et réduction dès « en attente » le couvrent sans code.

## 4. Notre arbitrage : WooCommerce ou sur-mesure ?

**Verdict : WooCommerce.** Un magasin indépendant a besoin de quelques dizaines de références, d'un paiement fiable et d'un back-office utilisable seul. Trois arguments vérifiables :

1. **Coût de licence nul pour notre périmètre.** `wp plugin list` montre deux extensions (`woocommerce` 11.3.1, `create-block-theme` 2.10.2), gratuites (GPL, wordpress.org). L'extension Stripe officielle est gratuite ; seul coût variable : la commission par transaction (grille publique stripe.com/fr/pricing). Un hébergement mutualisé PHP/MariaDB suffit.
2. **Le modèle de données est déjà là.** L'activation a créé 36 tables que notre dépôt ne décrit pas : `scripts/install.sh` tient en 60 lignes ; la reconstruction se mesure par `time scripts/install.sh`.
3. **Maintenance outillée.** Trois images Docker officielles (WordPress, WP-CLI, MariaDB) et l'image de l'éditeur de Mailpit ; mises à jour par `wp core update` et `wp plugin update --all` après `scripts/sauvegarde.sh`. WordPress étant très répandu, le client trouvera un prestataire pour reprendre la boutique.

**Quand le sur-mesure gagnerait.** Si le magasin vendait surtout des services (location, atelier, abonnements), voulait une application mobile native, ou synchronisait en temps réel caisse et plusieurs boutiques, le modèle WooCommerce deviendrait une contrainte et Strapi + Flutter, dont nous maîtrisons chaque table, redeviendrait rentable.
