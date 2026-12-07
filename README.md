# Vilaine Cycles — boutique en ligne (WordPress + WooCommerce)

Magasin de vélos fictif à Rennes : vente de vélos, accessoires et forfaits d'entretien.
Projet IRIS M1 · B3.2 CMS, e-commerce & mobile. Toutes les données (noms, adresses, e-mails) sont fictives.

## Lancer la boutique

Prérequis : Docker avec Docker Compose v2, `openssl`.

```sh
scripts/init-env.sh        # crée .env avec des mots de passe aléatoires (jamais versionné)
scripts/install.sh         # première installation : WordPress fr_FR, WooCommerce, réglages France/EUR
```

| Service | Adresse |
|---|---|
| Boutique | http://localhost:8080 |
| Administration | http://localhost:8080/wp-admin (identifiant : `WP_ADMIN_USER` dans `.env`) |
| E-mails (Mailpit) | http://localhost:8025 |

WP-CLI : `docker compose run --rm cli wp <commande>`.

## Reconstruire depuis une sauvegarde

```sh
scripts/init-env.sh
scripts/restauration.sh            # dernière sauvegarde de sauvegardes/, demande confirmation
```

> TODO (T-006) : captures et preuve de la restauration rejouée sur une autre machine.

## Captures

> TODO (T-009) : accueil, fiche produit, panier, commande, vue téléphone (390 px), boutique restaurée dans Docker.

## Sources des images

> TODO (T-002) : une ligne par image (produit, URL Unsplash/Pexels, auteur).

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
