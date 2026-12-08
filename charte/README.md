# Charte — Vilaine Cycles

Magasin de vélos **fictif** à Rennes, au bord de la Vilaine. Le nom, le logo et les couleurs sont créés pour ce projet ; ils ne reprennent ni le nom ni le logo d'un magasin existant.

| Élément | Valeur |
|---|---|
| Nom | Vilaine Cycles |
| Activité | Magasin de vélos (vente, atelier, conseils), Rennes |
| Logo | `charte/logo.svg` (fond transparent) · icône carrée `charte/icone.svg` |
| Couleur principale | `#1E3A4C` bleu ardoise : texte courant, titres, en-tête, pied de page |
| Couleur secondaire | `#3A7D6B` vert Vilaine : liens, badges (promo, nouveauté) |
| Couleur d'accent | `#F2994A` orange signal : boutons d'action, **toujours avec texte foncé `#1E3A4C`** |
| Couleur de fond | `#FAF8F4` blanc cassé : fond des pages |
| Police des titres | Barlow Condensed (Google Fonts, licence SIL Open Font License 1.1) |
| Police du texte | Inter (Google Fonts, licence SIL Open Font License 1.1) |
| Ton | Vouvoiement, chaleureux et concret |

## Contrastes (WCAG 2.1, seuil AA texte normal : 4,5:1)

| Texte | Fond | Ratio | Verdict |
|---|---|---|---|
| `#1E3A4C` bleu ardoise | `#FAF8F4` blanc cassé | 11,22:1 | AA et AAA |
| `#1E3A4C` texte foncé | `#F2994A` orange (bouton) | 5,34:1 | AA |
| `#3A7D6B` vert (lien) | `#FAF8F4` blanc cassé | 4,58:1 | AA |
| `#FAF8F4` blanc cassé | `#3A7D6B` vert (badge) | 4,58:1 | AA |
| `#FAF8F4` blanc cassé | `#1E3A4C` (en-tête foncé) | 11,22:1 | AA et AAA |

Interdits : texte orange sur fond clair (2,1:1) et texte blanc sur bouton orange (2,23:1). L'orange reste une couleur de surface (boutons, détail du logo), jamais une couleur de texte.

## Logo et icône

- `logo.svg` : pictogramme (vélo au-dessus d'une vague, la Vilaine) + « VILAINE CYCLES ». Fond transparent, lisible dès 40 px de haut. Le mot-symbole est vectorisé : ses lettres sont des contours (`path`) tracés depuis Barlow Condensed 700 en 34 px. Le logo s'affiche donc à l'identique sans la police, y compris dans une balise `<img>` ou un e-mail.
- `icone.svg` : pictogramme seul, carré 64 × 64 sur fond blanc cassé arrondi, pour l'icône du site (lisible à 32 px). Fond plein volontaire : un favicon doit rester visible sur un onglet sombre.
- WordPress refuse les SVG en média : les exports PNG sont dans `theme/assets/images/` (`logo.png` 900 × 192 à fond transparent, `icone.png` 512 × 512, taille minimale d'une icône de site) et sont importés par `scripts/setup-theme.sh`.

## Typographie

- Titres : Barlow Condensed, graisse 600 à 700, en capitales pour les grands titres de bannière.
- Texte : Inter, graisse 400 (gras 600), taille de base 16 px minimum.
- Les deux polices sont auto-hébergées dans `theme/assets/fonts/` (woff2, sous-ensemble latin, licence OFL jointe), sans CDN.

## Ton

On vouvoie le client, avec des phrases courtes et concrètes, sans jargon technique inutile.

- « Trouvez le vélo qui vous ressemble, nous l'ajustons pour vous en atelier. »
- « Votre commande est prête : passez la récupérer au magasin quand vous le souhaitez. »
