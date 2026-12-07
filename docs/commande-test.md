# T-004 — Commande de test de bout en bout

Compte rendu de la commande de test passée le 7 décembre 2026 sur une stack installée depuis un clone neuf de `main` (`scripts/init-env.sh`, `install.sh`, `seed-catalogue.sh`, `setup-vente.sh`, sans clés Stripe : seul le virement est proposé).

## Parcours

| Étape | Capture |
| --- | --- |
| Fiche produit « Kit d'éclairage USB avant et arrière » (34,90 €), ajout au panier | [01-fiche-produit.png](captures/01-fiche-produit.png) |
| Panier | [02-panier.png](captures/02-panier.png) |
| Page de commande : client fictif, livraison Colissimo, « Virement bancaire », CGV cochées | [03-commande.png](captures/03-commande.png) |
| Confirmation « Commande reçue », commande n° 50 | [04-confirmation.png](captures/04-confirmation.png) |
| E-mail « Votre commande sur Vilaine Cycles a été reçue » dans Mailpit | [05-email-mailpit.png](captures/05-email-mailpit.png) |
| WooCommerce › Commandes : n° 50, état « En attente » | [06-admin-commandes.png](captures/06-admin-commandes.png) |
| Détail de la commande n° 50 dans l'administration | [07-admin-detail-commande.png](captures/07-admin-detail-commande.png) |

Client fictif : Camille Martin, `camille.martin@exemple.test`, 8 rue de l'Exemple, 35000 Rennes.

## Montants attendus et constatés

Panier sous le seuil de 50 € : la livraison Colissimo est payante (6,90 € TTC, soit 5,75 € HT dans `scripts/setup-vente.sh`).

| Poste | HT | TVA 20 % | TTC |
| --- | --- | --- | --- |
| Kit d'éclairage USB × 1 | 29,08 € | 5,82 € | 34,90 € |
| Colissimo (48-72 h) | 5,75 € | 1,15 € | 6,90 € |
| **Total** | **34,83 €** | **6,97 €** | **41,80 €** |

Constaté dans WooCommerce (`wp wc shop_order get 50`) : `total` 41.80, `total_tax` 6.97, `shipping_total` 5.75, `shipping_tax` 1.15, ligne de taxe « TVA » 20 %, moyen de paiement `bacs` (« Virement bancaire »), état `on-hold`. Les mêmes montants figurent sur la page de confirmation et dans l'e-mail.

E-mails reçus dans Mailpit pour cette commande : « Votre commande sur Vilaine Cycles a été reçue » (client) et « [Vilaine Cycles] : Vous avez une nouvelle commande n°50 » (gérant).

## Remarques

- Les captures 01 à 03 ont été reprises par un second passage identique, **non validé** (sans clic sur « Commander »), car celles du premier passage avaient été prises pendant le chargement des blocs panier et commande. Seule la commande n° 50 existe ; la fiche produit affiche donc « 24 en stock » (25 avant la commande).
- Le panier affiche « Point relais » par défaut (méthode la moins chère) ; le choix de Colissimo se fait sur la page de commande.
