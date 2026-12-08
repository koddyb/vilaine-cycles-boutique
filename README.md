# Vilaine Cycles — boutique en ligne (WordPress + WooCommerce)

Magasin de vélos fictif à Rennes : vente de vélos, accessoires et forfaits d'entretien.
Projet IRIS M1 · B3.2 CMS, e-commerce & mobile. Toutes les données (noms, adresses, e-mails) sont fictives.

## Lancer la boutique

Prérequis : Docker avec Docker Compose v2, `openssl`.

```sh
scripts/init-env.sh        # crée .env avec des mots de passe aléatoires (jamais versionné)
scripts/install.sh         # première installation : WordPress fr_FR, WooCommerce, réglages France/EUR
scripts/setup-pages.sh     # pages en français (Boutique, Panier…), atelier, magasin, livraison et retours
```

| Service | Adresse |
|---|---|
| Boutique | http://localhost:8080 |
| Administration | http://localhost:8080/wp-admin (identifiant : `WP_ADMIN_USER` dans `.env`) |
| E-mails (Mailpit) | http://localhost:8025 |

WP-CLI : `docker compose run --rm cli wp <commande>`.

## Bonus T-010 : livraison offerte et webhook

Un bandeau présent sur toutes les pages lit le seuil dans la méthode « Livraison gratuite » de la zone France ; si elle n’est pas configurée, il affiche le seuil de démonstration de 50 €. Il ne change pas les règles de livraison.

Après l’installation WooCommerce et le lancement du stack, ouvrez un terminal pour le récepteur local (le secret est généré dans `.env` par `scripts/init-env.sh`) :

```sh
python3 scripts/webhook-receiver.py --host 0.0.0.0
```

Dans un second terminal, configurez le webhook « order.created » — le script est rejouable — puis créez une commande fictive :

```sh
scripts/setup-webhook.sh
scripts/test-webhook.sh
```

Le récepteur vérifie la signature HMAC WooCommerce et affiche la charge JSON reçue. Le webhook de démonstration est livré immédiatement afin que `test-webhook.sh` affiche son résultat avant de quitter. Gardez-le réservé à l’environnement local de démonstration, utilisez uniquement des données fictives (.test) et n’exposez pas le port 8765 sur un réseau public.

## Thème Vilaine Cycles

Le thème actif de la boutique est une **contribution de leo2Teuk** : un thème WordPress classique (PHP), dans [`Frontend/`](Frontend/). Il est monté dans le conteneur comme `wp-content/themes/vilaine-cycles-classique` (« Vilaine Cycles Classique » dans l'administration) et activé automatiquement par `scripts/install.sh` et `scripts/restauration.sh`. Il utilise les modèles natifs de WordPress et WooCommerce ; aucun constructeur de page n'est requis. Son pied de page relie les mentions légales, les CGV et la politique de confidentialité créées par `scripts/setup-vente.sh`.

Le dossier [`theme/`](theme/) est monté comme `wp-content/themes/vilaine-cycles` : il est réservé au thème enfant en blocs de Twenty Twenty-Five (T-007), dont le parent est installé par `scripts/install.sh` sans être activé.

Écart assumé : la partie 2 du sujet demande un thème en blocs (enfant de Twenty Twenty-Five, réglé dans l'éditeur de site). Le thème actif est un thème classique en PHP, contribution de leo2Teuk ; le thème en blocs est prévu dans `theme/` (T-007), qui ne contient encore aucun thème. Tant que `theme/` est vide, l'administration liste un thème cassé « vilaine-cycles » : c'est attendu.

Installation antérieure à ce changement : après `docker compose up -d`, lancez une fois `docker compose run --rm -T cli wp theme activate vilaine-cycles-classique`.

Pour basculer d'un thème à l'autre (le second seulement quand `theme/` contient un thème) :

```sh
docker compose run --rm -T cli wp theme activate vilaine-cycles-classique   # thème classique (Frontend/)
docker compose run --rm -T cli wp theme activate vilaine-cycles             # thème en blocs (theme/)
```

Tabula Ecommerce est une extension WordPress, et non un thème. Le frontend reprend l'organisation de boutique (bannière, catégories, sélection de produits et réassurance) dans un thème autonome, en respectant la charte Vilaine Cycles et le catalogue WooCommerce du dépôt.

## Reconstruire depuis une sauvegarde

```sh
scripts/init-env.sh                                              # .env de votre machine (jamais versionné)
scripts/restauration.sh --yes sauvegardes/demo/base-2026-12-08.sql   # base + médias du même jour
scripts/setup-vente.sh                                           # remet vos clés Stripe de test depuis .env
```

Sans argument, `scripts/restauration.sh` prend la sauvegarde la plus récente de `sauvegardes/` et demande confirmation (`--yes` la saute). Il :

1. démarre la stack, importe la base (`wp db import`) et extrait les médias (`medias-AAAA-MM-JJ.tar.gz`) dans `wp-content/uploads` ;
2. change l'adresse avec `wp search-replace` si elle diffère de `WP_URL` — **jamais** en modifiant le fichier SQL, qui contient des données sérialisées dont la longueur est comptée ;
3. réinstalle les extensions non versionnées (WooCommerce, Create Block Theme, WooCommerce Stripe Gateway) et active le thème en blocs `vilaine-cycles` ;
4. remet le mot de passe administrateur depuis `WP_ADMIN_PASSWORD` de votre `.env` (passé en variable d'environnement, jamais affiché ni écrit dans une commande) : connectez-vous avec l'identifiant affiché par le script et votre `WP_ADMIN_PASSWORD`.

La sauvegarde de démonstration ne contient **aucune clé** : Stripe est installé mais sans clés tant que `scripts/setup-vente.sh` n'a pas été lancé.

Répétition sans toucher à votre base de travail : un projet Compose séparé a ses propres volumes.

```sh
docker compose stop                                              # libère les ports 8080/8025 (sans -v)
COMPOSE_PROJECT_NAME=vilaine-restore scripts/restauration.sh --yes sauvegardes/demo/base-2026-12-08.sql
COMPOSE_PROJECT_NAME=vilaine-restore docker compose down -v      # supprime SEULEMENT les volumes de la répétition
docker compose up -d                                             # relance la boutique de travail
```

Preuve (8/12/2026, projet Compose neuf `vilaine-t006b`, volumes vides) : `scripts/restauration.sh --yes sauvegardes/demo/base-2026-12-08.sql` → boutique `/` et `/boutique/` en 200, Store API `/wp-json/wc/store/v1/products` en 200 avec 13 produits qui ont tous leur image (image servie en 200), `/wp-json/wc/v3/orders` en 401, connexion administrateur avec le `WP_ADMIN_PASSWORD` du `.env`, WooCommerce Stripe Gateway actif, thème `vilaine-cycles` actif, 0 erreur PHP dans les journaux. Cette preuve a été faite sur la machine du responsable du dépôt (koddyb) ; la partie 7.3 du sujet demande qu'un **autre membre** rejoue la restauration sur sa propre machine.

Restauration par un autre membre : <nom>, <date> — à compléter.

## Captures

> TODO (T-009) : accueil, fiche produit, panier, commande, vue téléphone (390 px), boutique restaurée dans Docker.

## Sources des images

Photos sous [licence Unsplash](https://unsplash.com/license), recadrées en carré 1200 × 1200 px, versionnées dans `scripts/catalogue/images/` et importées par `scripts/seed-catalogue.sh`.

| Produit | Fichier | Crédit |
| --- | --- | --- |
| Vélo de ville Quai Saint-Cyr | `velo-ville-1.jpg` | Photo par [Fernando Meloni](https://unsplash.com/@f_meloni) sur [Unsplash](https://unsplash.com/photos/black-cruiser-bicycle-leaning-on-gray-steel-post-ucimlmjCNoU) |
| Vélo de ville Quai Saint-Cyr | `velo-ville-2.jpg` | Photo par [Fernando Meloni](https://unsplash.com/@f_meloni) sur [Unsplash](https://unsplash.com/photos/female-beach-cruiser-bike-on-wall-va6b5ag3Jvo) |
| Vélo électrique Thabor E-500 | `vae-1.jpg` | Photo par [Markus Spiske](https://unsplash.com/@markusspiske) sur [Unsplash](https://unsplash.com/photos/a-close-up-of-a-bike-on-a-dirt-road-rO0RxqBumfg) |
| VTC Prévalaye | `vtc-1.jpg` | Photo par [Bernd 📷 Dittrich](https://unsplash.com/@hdbernd) sur [Unsplash](https://unsplash.com/photos/dark-blue-bicycle-on-metal-rack-oXn9qQ040ag) |
| VTC Prévalaye | `vtc-2.jpg` | Photo par [Axel Brunst](https://unsplash.com/@axelbrunst) sur [Unsplash](https://unsplash.com/photos/a-man-riding-a-bike-down-a-dirt-road-zYMXTb-KoSA) |
| Vélo de route Vilaine Sprint | `route-1.jpg` | Photo par [Mikkel Bech](https://unsplash.com/@bechbox) sur [Unsplash](https://unsplash.com/photos/black-road-bike-yjAFnkLtKY0) |
| Vélo de route Vilaine Sprint | `route-2.jpg` | Photo par [Paul Green](https://unsplash.com/@pgreen1983) sur [Unsplash](https://unsplash.com/photos/cyclist-on-winding-road-beneath-cliff-gOHfFgwyDNM) |
| Vélo enfant 16 pouces Petit Mail | `velo-enfant-1.jpg` | Photo par [F aint](https://unsplash.com/@faintsam) sur [Unsplash](https://unsplash.com/photos/a-pink-bicycle-with-training-wheels-parked-outside-uhQd3BTcgjQ) |
| Casque urbain Cesson | `casque-1.jpg` | Photo par [Kaffeebart](https://unsplash.com/@kaffeebart) sur [Unsplash](https://unsplash.com/photos/red-and-silver-motorcycle-handle-bar-ANt3z4PYFNA) |
| Antivol en U à code | `antivol-1.jpg` | Photo par [Susan Q Yin](https://unsplash.com/@syinq) sur [Unsplash](https://unsplash.com/photos/a-close-up-of-a-red-bike-with-snow-on-the-ground-63JS7mvPSa4) |
| Kit d'éclairage USB avant et arrière | `eclairage-1.jpg` | Photo par [Dave LZ](https://unsplash.com/@davelz03) sur [Unsplash](https://unsplash.com/photos/a-close-up-of-a-bicycle-handlebars-Vjanr_YJOME) |
| Sacoche de porte-bagages double | `sacoche-1.jpg` | Photo par [T (@tanyabarrow)](https://unsplash.com/@tanyabarrow) sur [Unsplash](https://unsplash.com/photos/red-bicycle-with-brown-pannier-bag-ohvjnwjgwzM) |
| Pompe haute pression avec manomètre | `pompe-1.jpg` | Photo par [Anton Savinov](https://unsplash.com/@tonchik) sur [Unsplash](https://unsplash.com/photos/a-man-using-a-magnifying-glass-to-take-a-picture-of-a-fire-Q5t8eNYgDsA) |
| Forfait révision essentielle | `atelier-revision-essentielle-1.jpg` | Photo par [Anton Savinov](https://unsplash.com/@tonchik) sur [Unsplash](https://unsplash.com/photos/a-man-working-on-a-bike-in-a-garage--cxC8iFx6V4) |
| Forfait révision complète | `atelier-revision-complete-1.jpg` | Photo par [camera obscura](https://unsplash.com/@cameraobscura2000) sur [Unsplash](https://unsplash.com/photos/workshop-wall-with-tools-and-workbench-v-LAxH7JSzI) |
| Forfait réparation de crevaison | `atelier-crevaison-1.jpg` | Photo par [Egor Myznik](https://unsplash.com/@vonshnauzer) sur [Unsplash](https://unsplash.com/photos/person-in-black-jacket-holding-bicycle-wheel-GKLmVfcXl0o) |

## API (Store API et REST API)

Collection Postman : `api/boutique.postman_collection.json` (variable `baseUrl`).

Lancement : `npx --yes newman run api/boutique.postman_collection.json` (6 requêtes, 19 tests). Le produit choisi (`productId`), le jeton du panier (`cartToken`) et la commande créée (`orderId`) sont mémorisés dans les variables de collection. Chaque passage crée une commande fictive par virement, « en attente », et retire 1 au stock du produit.

1. **`GET /wp-json/wc/store/v1/products`** : la requête envoie `Accept: application/json` et reçoit `200` avec `Content-Type: application/json`, ainsi que les en-têtes de pagination `X-WP-Total` et `X-WP-TotalPages`. Les prix sont en centimes (`prices.currency_minor_unit` = 2, `price` entier en chaîne), et le test retient l'accessoire simple en stock le moins cher.
2. **`GET /wp-json/wc/store/v1/cart`** : la requête n'envoie que `Accept` (aucun cookie) ; la réponse `200` porte un en-tête `Cart-Token` (jeton JWT du panier invité), mémorisé dans `cartToken`, ce qui crée un panier neuf à chaque passage.
3. **`POST /wp-json/wc/store/v1/cart/add-item`** : la requête envoie `Content-Type: application/json` et `Cart-Token: {{cartToken}}` avec le corps `{ "id", "quantity": 1 }`, puis reçoit `201 Created` et le panier mis à jour (le `Cart-Token` renvoyé est conservé s'il change).
4. **`GET /wp-json/wc/store/v1/cart`** (avec le jeton) : la requête renvoie le même en-tête `Cart-Token`, ce qui retrouve le panier côté serveur ; la réponse `200` contient l'article ajouté (`items_count` = 1).
5. **`POST /wp-json/wc/store/v1/checkout`** : la requête envoie `Content-Type: application/json` et `Cart-Token` (le jeton remplace l'en-tête `Nonce` exigé quand on passe par les cookies), avec une adresse fictive à Rennes (35000), un e-mail en `.test` et `payment_method: "bacs"` (virement) ; la réponse `200` renvoie `order_id` et le statut `on-hold` (en attente du virement).
6. **`GET /wp-json/wc/v3/orders`** sans clé : aucun en-tête d'authentification n'est envoyé, et la réponse est `401 Unauthorized` (`woocommerce_rest_cannot_view`), sans aucune commande.

Ce `401` est une bonne nouvelle : la REST API `wc/v3` donne accès aux commandes, aux clients, à leurs adresses et à leurs e-mails, donc à des données personnelles. Elle n'y répond qu'avec une clé API WooCommerce (`ck_…`/`cs_…`, liée à un utilisateur et à des droits de lecture ou d'écriture) ou un utilisateur authentifié qui a les droits suffisants. Un visiteur anonyme ne peut donc rien lire, tandis que la Store API publique ne donne accès qu'au catalogue et à son propre panier.

## Sauvegarde

```sh
scripts/sauvegarde.sh            # sauvegardes/base-AAAA-MM-JJ.sql + medias-AAAA-MM-JJ.tar.gz (non versionnés)
scripts/sauvegarde.sh demo       # sauvegardes/demo/ (versionné) : refuse d'écrire s'il trouve une clé
```

La base (`wp db export`) contient produits, commandes, pages et réglages ; l'archive des médias contient `wp-content/uploads` (images produits, logo), sans les journaux WooCommerce (`uploads/wc-logs`, qui peuvent contenir e-mails et erreurs de paiement). Le cœur WordPress et les extensions ne sont pas sauvegardés : ils se réinstallent.

### Sauvegarde nocturne (cron)

Sur le serveur, une tâche cron lance la sauvegarde chaque nuit à 3 h, puis copie le résultat **hors de la machine du site** : un disque qui casse, un serveur piraté ou supprimé emporte avec lui les sauvegardes qui y sont stockées.

```cron
# crontab -e (utilisateur qui lance Docker)
0 3 * * * cd /srv/vilaine-cycles && scripts/sauvegarde.sh nuit >> /var/log/vilaine-sauvegarde.log 2>&1 && rclone copy sauvegardes/nuit distant:vilaine-cycles/sauvegardes && find sauvegardes/nuit -mtime +7 -delete
```

- `rclone copy … distant:…` envoie les fichiers vers un stockage distant configuré une fois avec `rclone config` (bucket S3 compatible, OVH Object Storage, Google Drive, ou un autre serveur en SFTP). Les identifiants restent dans la configuration rclone du serveur, jamais dans ce dépôt ;
- le stockage distant garde 30 jours (règle de cycle de vie du bucket), le serveur seulement 7 (`find -mtime +7 -delete`) ;
- la base contient des données personnelles (clients, commandes) : bucket privé, chiffré (`rclone` crypt ou chiffrement côté stockage) ;
- une sauvegarde n'est fiable qu'une fois restaurée : on rejoue `scripts/restauration.sh` sur une stack séparée (voir ci-dessus) au moins une fois par mois.

### Pourquoi pas UpdraftPlus ?

| | Scripts du dépôt (`wp db export` + `tar`) | UpdraftPlus (extension) |
|---|---|---|
| Installation | rien à installer, WP-CLI dans Docker | extension à installer et tenir à jour dans WordPress |
| Planification | cron du serveur, indépendant de WordPress | WP-Cron : ne part que si le site reçoit des visites |
| Stockage distant | tout ce que gère `rclone` | Google Drive, Dropbox, S3… (certains en version payante) |
| Restauration | une commande, sur n'importe quelle machine avec Docker, adresse changée par `wp search-replace` | depuis l'administration d'un WordPress déjà installé ; migration vers une autre adresse en version payante |
| Versionnable, rejouable | oui (scripts dans Git, testés) | non : réglages dans la base, clics dans l'administration |
| Public visé | développeur, serveur avec accès SSH | client sur un hébergement mutualisé sans SSH ni cron |

Testé le 08/12/2026 sur une stack jetable (projet Compose `vilaine-updraft`, restauré depuis `sauvegardes/demo/`, puis supprimé) avec UpdraftPlus 1.26.17, version gratuite :

- **pas de commande WP-CLI** dans la version gratuite (`wp updraftplus` n'existe pas) : la sauvegarde se lance depuis l'administration (« Sauvegarder maintenant ») ou par WP-Cron (ici en déclenchant le hook `updraft_backup_all` avec `wp eval`) ;
- **ce qu'elle produit** : 51 Mo en 20 s dans `wp-content/updraft/` : base compressée (`-db.gz`, 150 Ko), `uploads` (10 Mo), extensions (27 Mo), thèmes (14 Mo), `mu-plugins` et « autres », plus un journal. Elle sauvegarde aussi les extensions et les thèmes, que nos scripts réinstallent ;
- **ce qu'elle fait de moins** : aucune planification par défaut (« manuelle ») et, une fois planifiée, elle dépend de WP-Cron donc des visites ; stockage **local par défaut** (« No remote despatch » dans le journal), dans le même volume que le site, donc perdu avec lui tant qu'aucun stockage distant n'est configuré ; restauration depuis l'administration d'un WordPress qui fonctionne avec UpdraftPlus installé, donc **inutilisable si WordPress ne démarre plus** (base corrompue, extension qui plante, serveur perdu), alors que `scripts/restauration.sh` part de zéro avec Docker.

Choix du projet : les scripts, rejouables et vérifiables depuis le dépôt. Sur un hébergement mutualisé sans accès SSH (voir cPanel), UpdraftPlus avec copie vers un stockage distant reste la solution la plus simple pour le client.

### Sauvegarde de démonstration sans secret

`sauvegardes/demo/` est versionné : la base a d'abord été restaurée sur un projet Compose jetable, **purgée dans la base** (jamais dans le fichier SQL), puis exportée par `scripts/sauvegarde.sh demo` : options Stripe supprimées (clés, compte, caches), clés API REST et webhooks supprimés, sessions vidées, comptes non fictifs supprimés, e-mails en `*.test`, mot de passe administrateur remplacé par un mot de passe aléatoire jamais affiché. La base de travail n'a jamais été importée ni purgée.

Contrôles avant commit (aucun résultat attendu) :

```sh
grep -nE "sk_test|pk_test|rk_test|sk_live|pk_live|rk_live|whsec_|(ck|cs)_[0-9a-f]{40}" sauvegardes/demo/*.sql
tar -xzOf sauvegardes/demo/medias-2026-12-08.tar.gz | grep -aE "sk_test|pk_test|rk_test|sk_live|pk_live|rk_live|whsec_|(ck|cs)_[0-9a-f]{40}"
```

Le contrôle du sujet `git grep -nE "ck_|cs_|password|DB_PASSWORD"` remonte des lignes de `sauvegardes/demo/base-2026-12-08.sql` et la ligne `Binary file sauvegardes/demo/medias-2026-12-08.tar.gz matches`. Ce sont des fausses alertes, aucune ne contient de secret :

| Motif | Ce qui est trouvé | Pourquoi ce n'est pas un secret |
|---|---|---|
| `ck_` | `_stock_status`, `stock_status`, `stock_quantity`, `order_stock_reduced`, `wp_wc_stock_notifications`, `wp_wc_stock_notificationmeta`, `woocommerce_*_stock_*` (format, alertes, réservation, notifications), `taxonomy_term_id_in_stock_product_or_parent_id` ; `wp_dashboard_quick_press_last_post_id` ; `woocommerce_feature_block_email_editor_enabled`, `woocommerce_feature_block_editor_unified_assets_enabled`, `_transient_wp_core_block_css_files` ; `woocommerce_downloads_redirect_fallback_allowed` ; `jetpack_v2_heartbeat`, `jetpack_clean_nonces` (tâches WP-Cron), `jetpack_connection_active_plugins`, `_transient_jetpack_autoloader_plugin_paths` ; `wc_stripe_option_lock_cleanup`, `action_scheduler_lock_async` ; `hack_file` ; `default_pingback_flag` | « sto**ck_** », « qui**ck_** », « blo**ck_** », « fallba**ck_** », « jetpa**ck_** » (bibliothèque de connexion livrée avec WooCommerce), « lo**ck_** », « ha**ck_** », « pingba**ck_** » : stock, brouillon rapide, éditeur en blocs, verrous de tâches et réglages WordPress, pas une clé `ck_` (une vraie clé fait 40 caractères hexadécimaux après `ck_`, et la table des clés API est vide) |
| `cs_` | `saved_cs_client` (lignes `CREATE TABLE` de mysqldump), `woocommerce_bacs_settings`/`woocommerce_bacs_accounts`, `woocommerce_analytics_*`, `stripe_bacs_debit`, `stripe_au_becs_debit` | « ba**cs_** », « analyti**cs_** », « be**cs_** » : virement bancaire et statistiques, pas une clé `cs_` |
| `password` | `post_password` (colonne des articles), règles de réécriture `lost-password` de « Mon compte », `woocommerce_registration_generate_password`, `woocommerce_myaccount_lost_password_endpoint`, `wc_stripe_express_checkout_password_cleanup_batch`, `api_password` et `sandbox_api_password` (réglages PayPal) | noms d'options et de colonnes ; les deux réglages PayPal sont vides (`s:0:""`) |
| `DB_PASSWORD` | aucune ligne | le mot de passe de la base n'est jamais dans un export |
| `ck_` (archive des médias) | `Binary file sauvegardes/demo/medias-2026-12-08.tar.gz matches` : 1 `ck_` dans les octets compressés de l'archive, et 1 dans les octets bruts d'une image (`uploads/2026/12/vtc-1-1-768x768.jpg`) une fois décompressée ; aucun `cs_`, `password` ni `DB_PASSWORD` | ce sont trois octets pris au hasard dans des données binaires ; les 130 fichiers de l'archive sont des images, sauf `uploads/woocommerce_uploads/.htaccess` et `index.html`, sans secret. Vérification : `tar -xzOf sauvegardes/demo/medias-2026-12-08.tar.gz \| grep -aE '(ck\|cs)_[0-9a-f]{40}'` ne renvoie rien |

Le seul compte est l'administrateur `gerant-vilaine`, en `gerant@vilaine-cycles.test`, avec un mot de passe aléatoire que personne ne connaît : `scripts/restauration.sh` le remplace par le `WP_ADMIN_PASSWORD` de votre `.env`.

## Sécurité

> TODO (T-009) : cinq mesures mises en place ou prévues, chacune avec le risque couvert.

## Hébergement mutualisé (cPanel)

> TODO (T-009) : SFTP, phpMyAdmin, `wp-config.php`, HTTPS, et quand choisir cPanel ou Docker.
