# Thème enfant en blocs « Vilaine Cycles »

Thème enfant de **Twenty Twenty-Five** (`Template: twentytwentyfive`), monté dans `wp-content/themes/vilaine-cycles`. Il applique la charte de `charte/README.md` avec les blocs natifs de WordPress et de WooCommerce uniquement, sans constructeur de pages.

Installation : `scripts/setup-theme.sh` importe le logo et l'icône en médias (sans doublon), règle `custom_logo`, `site_logo`, `site_icon` et les couleurs des e-mails WooCommerce, puis active le thème. Le script est rejouable. Les titres des pages WooCommerce relèvent de `scripts/setup-pages.sh`.

## Arborescence

| Fichier | Rôle |
|---|---|
| `style.css` | En-tête du thème enfant, sans CSS : tous les styles sont dans `theme.json` |
| `theme.json` | Palette, polices, tailles, boutons, liens, focus visible, styles des blocs (Styles globaux) |
| `functions.php` | Catégorie de compositions, styles de groupe `vc-slate` (fond ardoise) et `vc-card` (carte blanche) dont les couleurs sont définies dans `theme.json`, URL de la boutique lue dans l'option WooCommerce |
| `parts/header.html` | Logo du site, titre, slogan, menu, lien compte, mini-panier |
| `parts/footer.html` | Adresse, liens vers les mentions légales, les CGV et la politique de confidentialité |
| `templates/front-page.html` | Accueil : bannière, sélection de produits, rayons, réassurance |
| `templates/single-product.html` | Fiche produit |
| `templates/archive-product.html` | Boutique et pages de catégorie |
| `patterns/hero.php` | Bannière avec appel à l'action vers la boutique |
| `patterns/reassurance.php` | Livraison offerte dès 50 €, 14 jours de rétractation, paiement sécurisé |
| `assets/fonts/` | Inter (variable 400 à 700) et Barlow Condensed (600, 700), sous-ensemble latin, licence SIL OFL 1.1 (`OFL-*.txt`) |
| `assets/images/` | `logo.png` (900 × 192, fond transparent) et `icone.png` (512 × 512), exportés depuis `charte/*.svg` |

## Règles de design

- **Aucune couleur ni police posée bloc par bloc** dans les gabarits. Les fonds sombres et les cartes passent par les styles de bloc `is-style-vc-slate` et `is-style-vc-card`, réglés dans `theme.json`. L'éditeur ne propose que la palette de la charte (couleurs et tailles personnalisées désactivées).
- La palette garde les slugs du thème classique `Frontend/` : `ink`, `river`, `signal`, `paper` et `white`.
- Contrastes (charte) : bouton orange toujours avec texte ardoise (5,34:1). L'orange n'est jamais utilisé pour du texte. Les liens verts ont au moins 16 px (4,58:1). Sur fond ardoise, texte et liens sont en blanc cassé (11,22:1).
- Focus visible : contour de 3 px (couleur du texte pour les liens, ardoise pour les boutons, blanc cassé sur fond ardoise).
- Titres : un seul `h1` par page (bannière, titre du produit, titre de l'archive), puis `h2` et `h3` dans l'ordre. Le titre du site dans l'en-tête est un paragraphe (`level: 0`).
- Aucun slug de page WooCommerce n'est écrit en dur. La bannière lit l'URL de la boutique avec `wc_get_page_permalink('shop')`. Le menu pointe vers `/?post_type=product` et `/?product_cat=<slug>`, des URL valables quels que soient les permaliens. Le compte et le panier passent par les blocs WooCommerce. Les liens légaux du pied de page reprennent les slugs créés par `scripts/setup-vente.sh`.

## Changements apportés aux gabarits WooCommerce

Base : gabarits « blockified » de WooCommerce 11.3.

### Fiche produit (`single-product.html`)

- **Encadré de réassurance sous le bouton « Ajouter au panier »** (livraison offerte dès 50 €, 14 jours pour changer d'avis, paiement sécurisé). Pourquoi : le client hésite au moment d'ajouter au panier. Lui rappeler à cet endroit les frais de port et les retours lève les objections les plus fréquentes, avec les règles de vente réelles de la boutique.
- **Colonnes 55 / 45** : la galerie gagne de la place, ce qui compte pour un vélo dont on veut voir les détails. Méta (référence, catégorie, étiquettes) empilée et traduite (« Catégorie : », « Étiquettes : »).
- Tailles et couleurs du prix et du titre retirées du gabarit et reprises dans `theme.json`.

### Boutique et catégories (`archive-product.html`)

- **Colonne « Rayons »** à droite (sous les produits à 390 px) : liste des catégories avec leur nombre de produits et un encart « Besoin d'un conseil ? ». Pourquoi : on passe d'un rayon à l'autre sans revenir au menu, et l'encart rappelle le service atelier du magasin.
- **Catégorie affichée sur chaque carte produit** et badge promo visible (vert, texte blanc cassé). Pourquoi : on reconnaît d'un coup d'œil un vélo, un accessoire ou un forfait atelier, et les promotions ressortent.

## Limites connues

- Un gabarit modifié dans l'éditeur du site est enregistré en base et prend le pas sur ces fichiers. `scripts/setup-theme.sh` le signale par un avertissement.
- Les polices ne contiennent que le sous-ensemble latin, ce qui couvre le français, « € » et « œ » compris.
