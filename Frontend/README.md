# Thème Vilaine Cycles Classique

Thème WordPress classique compatible WooCommerce, contribution de leo2Teuk au projet. Les modèles et styles sont autonomes, tandis que les pages boutique, produit, panier et commande restent rendus par les modèles natifs de WooCommerce.

## Installation locale du dépôt

Les services `wordpress` et `cli` montent ce dossier à `wp-content/themes/vilaine-cycles-classique` (le nom `vilaine-cycles` est réservé au thème en blocs de `theme/`). `scripts/install.sh` active le thème lors d'une installation neuve ; `scripts/restauration.sh` le réactive après l'import d'une sauvegarde. Pour le réactiver à la main : `docker compose run --rm -T cli wp theme activate vilaine-cycles-classique`.

## Contenu

- `front-page.php` : accueil avec les catégories, les vélos mis en avant et les forfaits atelier du catalogue.
- `functions.php` : prise en charge WordPress/WooCommerce, navigation et conteneurs des pages boutique ; sans menu de pied de page assigné, le pied de page affiche les mentions légales, les CGV et la politique de confidentialité (pages de `scripts/setup-vente.sh`, permaliens lus à l'exécution, lien omis si la page manque).
- `functions.php` retire aussi la barre latérale de WooCommerce (le thème n'en déclare pas : WordPress afficherait ses widgets par défaut). Sans menu principal assigné, « Atelier » mène à la page `atelier` si elle est publiée (sinon à la catégorie) et « Le magasin » s'ajoute si la page `le-magasin` est publiée ; le pied de page ajoute « Livraison et retours » si la page `livraison-et-retours` est publiée.
- `page-atelier.php` (page `atelier`) : hero, contenu de la page, puis la grille des forfaits de la catégorie `atelier`. `page-le-magasin.php` (page `le-magasin`) : hero, contenu de la page (adresse, horaires, contact), lien OpenStreetMap (pas d'iframe). Le hero partagé est `vilaine_cycles_page_hero()` dans `functions.php`.
- `style.css` et `theme.json` : charte Vilaine Cycles, responsive, styles de boutique et palette de blocs. La section « WooCommerce pages » de `style.css` remplace les couleurs par défaut de WooCommerce (violet des boutons, prix, stock, onglets, notices, blocs panier et commande) par celles de la charte et applique les cartes produit de l'accueil à toutes les listes.
- Les fichiers `header.php`, `footer.php`, `page.php`, `single.php`, `index.php` et `404.php` assurent le rendu WordPress général.

Tabula Ecommerce (archive `tabula-ecommerce-1.5.23.zip`) est une extension orientée Elementor/Astra, pas un thème. Le présent frontend reprend la structure de présentation d'une boutique (hero, catégories, produits, réassurance) avec les API natives de WordPress/WooCommerce ; il ne requiert ni l'extension Tabula, ni Elementor, ni Astra.

Couleurs et contenus se réfèrent à `charte/README.md`, `scripts/install.sh` et `scripts/seed-catalogue.sh` dans le dépôt. Les visuels du hero et des cartes catégories sont ceux du catalogue WooCommerce importé par `scripts/seed-catalogue.sh`.
