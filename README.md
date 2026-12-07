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
scripts/init-env.sh
scripts/restauration.sh            # dernière sauvegarde de sauvegardes/, demande confirmation
```

> TODO (T-006) : captures et preuve de la restauration rejouée sur une autre machine.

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

> TODO (T-006) : tâche cron nocturne, stockage distant, comparaison avec UpdraftPlus.

## Sécurité

> TODO (T-009) : cinq mesures mises en place ou prévues, chacune avec le risque couvert.

## Hébergement mutualisé (cPanel)

> TODO (T-009) : SFTP, phpMyAdmin, `wp-config.php`, HTTPS, et quand choisir cPanel ou Docker.
