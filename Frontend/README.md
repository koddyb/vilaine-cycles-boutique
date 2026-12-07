# Thème Vilaine Cycles

Thème WordPress classique compatible WooCommerce. Les modèles et styles sont autonomes, tandis que les pages boutique, produit, panier et commande restent rendus par les modèles natifs de WooCommerce.

## Installation locale du dépôt

Le service `wordpress` monte ce dossier à `wp-content/themes/vilaine-cycles`. `scripts/install.sh` active le thème lors d'une installation neuve ; `scripts/restauration.sh` le réactive après l'import d'une sauvegarde.

## Contenu

- `front-page.php` : accueil avec les catégories, les vélos mis en avant et les forfaits atelier du catalogue.
- `functions.php` : prise en charge WordPress/WooCommerce, navigation et conteneurs des pages boutique.
- `style.css` et `theme.json` : charte Vilaine Cycles, responsive, styles de boutique et palette de blocs.
- Les fichiers `header.php`, `footer.php`, `page.php`, `single.php`, `index.php` et `404.php` assurent le rendu WordPress général.
- La location utilise le must-use plugin `mu-plugins/vilaine-rentals.php` et le shortcode `[vilaine_rentals]`. `scripts/seed-catalogue.sh` ajoute les tarifs de démonstration et la page `/location/`.

Les réservations sont par demi-journée (matin 9 h–13 h ou après-midi 14 h–18 h) ou journée complète. Le tarif demi-journée correspond à la moitié du tarif journalier. Les cautions sont facturées au paiement puis remboursées manuellement par le magasin après le retour du vélo. Les tarifs de démonstration sont modifiables dans les données du produit WooCommerce.

Les locations nécessitent la passerelle Stripe activée en mode test par `scripts/setup-vente.sh`. Elles n’utilisent pas la livraison et doivent être placées dans un panier séparé des achats.

Tabula Ecommerce (archive `tabula-ecommerce-1.5.23.zip`) est une extension orientée Elementor/Astra, pas un thème. Le présent frontend reprend la structure de présentation d'une boutique (hero, catégories, produits, réassurance) avec les API natives de WordPress/WooCommerce ; il ne requiert ni l'extension Tabula, ni Elementor, ni Astra.

Couleurs et contenus se réfèrent à `charte/README.md`, `scripts/install.sh` et `scripts/seed-catalogue.sh` dans le dépôt. Les visuels du hero et des cartes catégories sont ceux du catalogue WooCommerce importé par `scripts/seed-catalogue.sh`.
