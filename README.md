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

> TODO (T-005) : une phrase par requête sur les en-têtes envoyés et reçus.

## Sauvegarde

> TODO (T-006) : tâche cron nocturne, stockage distant, comparaison avec UpdraftPlus.

## Sécurité

> TODO (T-009) : cinq mesures mises en place ou prévues, chacune avec le risque couvert.

## Hébergement mutualisé (cPanel)

> TODO (T-009) : SFTP, phpMyAdmin, `wp-config.php`, HTTPS, et quand choisir cPanel ou Docker.
