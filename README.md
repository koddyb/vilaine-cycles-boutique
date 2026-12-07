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

> TODO (T-005) : une phrase par requête sur les en-têtes envoyés et reçus.

## Sauvegarde

> TODO (T-006) : tâche cron nocturne, stockage distant, comparaison avec UpdraftPlus.

## Sécurité

> TODO (T-009) : cinq mesures mises en place ou prévues, chacune avec le risque couvert.

## Hébergement mutualisé (cPanel)

> TODO (T-009) : SFTP, phpMyAdmin, `wp-config.php`, HTTPS, et quand choisir cPanel ou Docker.
