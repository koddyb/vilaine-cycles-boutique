# Contribuer à Vilaine Cycles

Ce guide vous permet de lancer la boutique sur votre machine, puis de prendre une des tâches restantes du projet. Lisez-le en entier avant votre première branche.

Déjà en place sur `main` : charte graphique (`charte/`), catalogue de 13 produits (`scripts/seed-catalogue.sh`), réglages de vente (`scripts/setup-vente.sh` : TVA, livraison, virement, Stripe en test, code promo, pages légales dans `scripts/pages/`), note de cadrage (`NOTE.md`), collection Postman de l'API (`api/boutique.postman_collection.json`).

## 1. Mise en route depuis un clone neuf

### Prérequis

- Docker avec Docker Compose v2 (commande `docker compose`, pas `docker-compose`).
- `openssl` (utilisé par `scripts/init-env.sh` pour générer les mots de passe).
- `jq` (exigé par `scripts/seed-catalogue.sh` et `scripts/setup-vente.sh` pour lire les réponses JSON de WP-CLI).
- `sha256sum` (utilisé par `scripts/seed-catalogue.sh` pour les images ; fourni d'office sous Linux et WSL).
- Node.js avec `npx`, uniquement pour lancer les tests Postman avec newman.
- Git et un terminal bash.
- Système : Linux, macOS ou Windows avec WSL 2 (pas Git Bash ni PowerShell).
- Sous Windows, si un script échoue avec `env: 'bash\r': No such file or directory` : Git pour Windows (`core.autocrlf=true`) a converti les fins de ligne en CRLF au clonage. Le fichier `.gitattributes` l'empêche désormais ; pour réparer un clone existant, lancez dans WSL, à la racine du dépôt, `git config core.autocrlf input`, puis `rm scripts/*.sh .env.example` et `git checkout -- scripts .env.example` (cela écrase vos modifications éventuelles de ces fichiers : mettez-les de côté avant), puis lancez `scripts/init-env.sh` si `.env` n'existe pas encore (le script ne touche pas un `.env` existant).

Rien d'autre à installer : WordPress, WooCommerce et WP-CLI tournent dans les conteneurs. Par défaut, la boutique écoute sur le port 8080 et Mailpit sur le port 8025. Si l'un de ces ports est déjà pris sur votre machine, ajoutez dans votre `.env` `WP_PORT` (et `WP_URL` avec le même port, ex. `http://localhost:8081`) ou `MAILPIT_PORT`, avant de lancer `scripts/install.sh`.

### Étapes

```bash
git clone <url-du-dépôt> vilaine-cycles
cd vilaine-cycles
scripts/init-env.sh          # crée .env (mode 600) avec des mots de passe aléatoires
scripts/install.sh           # démarre la stack, installe WordPress, WooCommerce, réglages de base
scripts/seed-catalogue.sh    # 3 catégories, 13 produits, images
scripts/setup-vente.sh       # TVA, livraison, paiements, code promo, pages légales
```

- `scripts/init-env.sh` ne remplace jamais un `.env` existant. Il remplit `DB_PASSWORD`, `DB_ROOT_PASSWORD`, `WP_ADMIN_USER` et `WP_ADMIN_PASSWORD`. Votre mot de passe administrateur se trouve dans `.env`, sous `WP_ADMIN_PASSWORD`.
- `scripts/install.sh` démarre lui-même la stack. Les deux scripts suivants, non : la stack doit déjà tourner (`docker compose up -d`) et WordPress doit être installé.
- Installation antérieure à ce changement : après `docker compose up -d`, lancez une fois `docker compose run --rm -T cli wp theme activate vilaine-cycles-classique`.
- Les quatre scripts sont rejouables : les relancer met à jour sans créer de doublon.

### Clés Stripe de test

Le responsable du dépôt vous transmet les clés Stripe **de test** en privé. Ajoutez-les vous-même dans votre `.env` (jamais dans Git, jamais dans un canal public : groupe de discussion, ticket, capture) :

```
STRIPE_TEST_PUBLISHABLE_KEY=...
STRIPE_TEST_SECRET_KEY=...
```

`scripts/setup-vente.sh` configure Stripe **en dernier**. Sans clés valides, il s'arrête sur une erreur Stripe, mais tous les autres réglages (TVA, livraison, virement, code promo, pages légales, case de consentement) sont déjà appliqués : la boutique fonctionne avec le paiement par virement.

### Adresses

| Service | Adresse |
|---|---|
| Boutique | http://localhost:8080 (ou le port `WP_PORT` de votre `.env`) |
| Administration | http://localhost:8080/wp-admin (identifiant `WP_ADMIN_USER` dans `.env`) |
| E-mails (Mailpit) | http://localhost:8025 (ou le port `MAILPIT_PORT` de votre `.env`) |

### Commandes utiles

- Démarrer : `docker compose up -d` · arrêter : `docker compose stop`.
- WP-CLI : `docker compose run --rm -T cli wp <commande>` (commandes WooCommerce : ajouter `--user=<identifiant WP_ADMIN_USER de votre .env>`).
- API publique : `curl -s http://localhost:8080/wp-json/wc/store/v1/products` doit répondre 200 ; `curl -si http://localhost:8080/wp-json/wc/v3/orders` doit répondre 401.
- Tests Postman : `npx --yes newman run api/boutique.postman_collection.json`. Si vous avez changé `WP_PORT`, remplacez 8080 dans les `curl` ci-dessus et ajoutez `--env-var baseUrl=http://localhost:<WP_PORT>` à la commande newman.

## 2. Tâches à prendre

Inscrivez votre prénom dans la case « Qui » (par une PR sur ce fichier ou en le signalant au groupe) avant de commencer. Le **thème en blocs (T-007, dossier `theme/`)** est pris en charge par le responsable du dépôt : ne le prenez pas. Le thème classique actif (`Frontend/`, monté comme `vilaine-cycles-classique`) est une contribution déjà intégrée.

### T-004 — Commande de test de bout en bout

- **Qui : Adalbert MBOUDOU**
- **Objectif** : prouver qu'un client peut acheter : fiche produit → panier → commande payée par virement → e-mail de confirmation reçu.
- **Partie du sujet** : vente / commande de test.
- **Critères vérifiables** :
  - une commande passée depuis la boutique (client fictif, e-mail en `.test`), paiement « Virement bancaire » ;
  - la commande apparaît dans WooCommerce › Commandes avec la TVA et les frais de livraison attendus ;
  - l'e-mail de confirmation est visible dans Mailpit (http://localhost:8025) ;
  - captures : fiche produit, panier, page de commande, confirmation, e-mail dans Mailpit.
- **Fichiers concernés** : captures (dossier à convenir pour le README, ex. `docs/captures/`), éventuellement un court compte rendu.
- **Dépendances** : catalogue et vente (déjà sur `main`).
- **Branche proposée** : `test/commande-bout-en-bout`.

### T-006 — Sauvegarde de démonstration et restauration sur une stack neuve

- **Qui : koddyb**
- **Statut** : en attente de la restauration par un autre membre. Sauvegarde livrée (`feat/sauvegarde-demo`) : `sauvegardes/demo/base-2026-12-08.sql` et `sauvegardes/demo/medias-2026-12-08.tar.gz`, sans secret, restaurés sur une stack neuve **sur la machine de koddyb** (preuve dans le README, « Reconstruire depuis une sauvegarde »). La partie 7.3 du sujet exige qu'un autre membre la rejoue sur sa propre machine : suivez « Restaurer la démo sur votre machine » ci-dessous, puis inscrivez votre nom et la date à la ligne « Restauration par un autre membre » du README.
- **Partie du sujet** : sauvegarde et restauration (partie 7).
- **Restaurer la démo sur votre machine** (clone neuf, Docker) :
  1. `scripts/init-env.sh` ;
  2. `scripts/restauration.sh --yes sauvegardes/demo/base-2026-12-08.sql` : importe la base, extrait les médias, change l'adresse par `wp search-replace` si besoin, réinstalle WooCommerce, Create Block Theme et WooCommerce Stripe Gateway, active le thème `vilaine-cycles`, et remet le mot de passe administrateur depuis le `WP_ADMIN_PASSWORD` de votre `.env` (jamais affiché ni tapé en ligne de commande) ;
  3. `scripts/setup-vente.sh` pour remettre vos clés Stripe de test (la démo n'en contient aucune) ;
  4. pour répéter sans écraser votre base de travail : `docker compose stop`, puis `COMPOSE_PROJECT_NAME=vilaine-restore scripts/restauration.sh --yes …` (volumes séparés), et enfin `docker compose up -d`.
- **Refaire la sauvegarde de démo** (jamais sur votre base de travail) :
  1. exportez votre stack sans la modifier : `scripts/sauvegarde.sh` (non versionné) ;
  2. `docker compose stop`, puis restaurez cet export sur un projet jetable : `COMPOSE_PROJECT_NAME=vilaine-demo scripts/restauration.sh --yes sauvegardes/base-AAAA-MM-JJ.sql` ;
  3. purgez **dans la base de ce projet**, jamais dans le fichier SQL : options `%stripe%` (clés, compte, caches), table `wp_woocommerce_api_keys` (clés REST), table `wp_wc_webhooks`, sessions WooCommerce et `session_tokens`, transients, comptes dont l'e-mail n'est pas en `*.test`, e-mails d'administration en `*.test`, puis mot de passe administrateur aléatoire (`wp_set_password(wp_generate_password(40))` dans un `wp eval`, jamais affiché) ;
  4. `COMPOSE_PROJECT_NAME=vilaine-demo scripts/sauvegarde.sh demo` : le script refuse d'écrire et supprime les fichiers s'il trouve `sk_`/`pk_`/`rk_`/`whsec_` ou une clé `ck_`/`cs_` ;
  5. justifiez les fausses alertes du `git grep -nE "ck_|cs_|password|DB_PASSWORD"` (tableau dans le README, section « Sauvegarde ») ;
  6. supprimez le projet jetable (`COMPOSE_PROJECT_NAME=vilaine-demo docker compose down -v`, après avoir vérifié le nom du projet) et l'export brut, puis `docker compose up -d`.
- **Fichiers** : `scripts/sauvegarde.sh`, `scripts/restauration.sh`, `sauvegardes/demo/`, `README.md` (protégés : `scripts/restauration.sh`, `sauvegardes/`, accord du responsable du dépôt donné).

### T-009 — README final

- **Qui : Antoine**
- **Objectif** : terminer le README rendu avec le projet.
- **Partie du sujet** : documentation et rendu.
- **Critères vérifiables** :
  - 6 captures : accueil, fiche produit, panier, commande, vue téléphone (390 px de large), boutique restaurée dans Docker ;
  - 5 mesures de sécurité, chacune avec le risque qu'elle couvre ;
  - un paragraphe sur l'hébergement mutualisé (cPanel) ;
  - un test de l'extension UpdraftPlus : ce qu'elle fait de plus et de moins que notre script de sauvegarde ;
  - la section de lancement complétée avec `scripts/seed-catalogue.sh`, `scripts/setup-vente.sh` et les noms des variables `STRIPE_TEST_PUBLISHABLE_KEY` et `STRIPE_TEST_SECRET_KEY` (jamais leurs valeurs) ;
  - sources des images à jour.
- **Fichiers concernés** : `README.md`, captures.
- **Dépendances** : T-004 (captures de commande), T-006 (capture de restauration), thème T-007 (captures définitives).
- **Branche proposée** : `docs/readme-final`.

### T-010 — Bonus : livraison offerte et webhook

- **Qui : MONGUE TEUKEU LEO**
- **Objectif** : deux bonus du sujet.
  1. Un bandeau « Livraison offerte dès 50 € » affiché sur le site, en moins de 50 lignes.
  2. Un webhook WooCommerce « commande créée » reçu et affiché par un petit script.
- **Partie du sujet** : bonus.
- **Critères vérifiables** :
  - le bandeau tient en moins de 50 lignes, vérifie `ABSPATH`, échappe ses sorties, préfixe ses fonctions par `vilaine_` ;
  - il s'affiche sur toutes les pages (au moins boutique, fiche produit et panier), aux couleurs de la charte ;
  - il ne modifie pas les règles de livraison : la gratuité existe déjà (`scripts/setup-vente.sh`) ;
  - le seuil est lu dans les réglages de la méthode « Livraison gratuite » (`free_shipping`) de la zone France plutôt que codé en dur ; à défaut, gardez 50 €, cohérent avec `scripts/setup-vente.sh` ;
  - une commande de test déclenche le webhook, et le script affiche la charge reçue ;
  - le webhook est créé par un script WP-CLI rejouable ; son secret éventuel vient de `.env`.
- **Fichiers concernés** : `mu-plugins/` ou un dossier dédié, un script dans `scripts/`, une section du README.
- **Dépendances** : vente (déjà sur `main`).
- **Branche réalisée** : `feat/bonus-livraison-webhook`.

## 3. Exigences du sujet pour le groupe

- **Commits réguliers de plusieurs membres** : l'historique Git doit montrer le travail de chacun.
- **Restauration rejouée par un autre membre** sur sa propre machine (voir T-006).
- **Tous les membres parlent à la soutenance** : préparez chacun la partie que vous avez réalisée.

## 4. Règles de travail

### Branches et commits

- Une branche par tâche, nommée `<type>/<slug>` (ex. `feat/sauvegarde-demo`), créée depuis `main` à jour.
- Commits en anglais au format conventional commits : `type(scope): sujet à l'impératif`, moins de 72 caractères, scope = dossier touché. Exemple : `docs(readme): add security measures`.
- Types : `feat`, `fix`, `docs`, `chore`, `build`, `refactor`, `test`, `style`, `perf`, `ci`.
- Pour récupérer `main`, fusionnez `main` **dans** votre branche (`git merge origin/main`).
- Ouvrez une PR vers `main`, relue par **un autre membre**. Le responsable du dépôt fusionne.
- Jamais de commit ni de push sur `main`, jamais de force push.

### Secrets

- `.env` n'est jamais versionné ; seuls les **noms** de variables apparaissent dans le dépôt.
- Avant chaque PR : `git grep -nE "ck_|cs_|password|DB_PASSWORD"` ne doit montrer que des noms de variables, hors lignes de `sauvegardes/demo/` justifiées une à une comme fausses alertes (voir T-006), et `git grep -nE "sk_test|pk_test|rk_test"` ne doit rien montrer.
- Aucune clé dans une capture, un log, la collection Postman ou un message.

### Données et images

- Données 100 % fictives : clients, adresses, e-mails en `.test` (ex. `client@exemple.test`).
- Images Unsplash ou Pexels uniquement, source ajoutée au README. Jamais d'image d'un site de marque.

### Configuration

- Toute configuration WooCommerce passe par un script WP-CLI rejouable dans `scripts/`, pas par des clics dans l'administration : la boutique doit se reconstruire depuis le dépôt.
- Un script rejoué ne doit créer aucun doublon (recherche par SKU, slug ou nom avant création).
- Les règles de vente (TVA 20 %, prix saisis TTC, frais et seuil de livraison, code promo) ne changent pas sans accord du groupe.

### Interdits

- Jamais `docker compose down -v` ni `docker volume rm` : ces commandes effacent la base et les médias.
- `scripts/restauration.sh` **remplace** votre base locale : lancez d'abord `scripts/sauvegarde.sh`. Jamais d'import SQL ni de `search-replace` à la main, hors des scripts.
- Jamais de modification d'un fichier protégé (`docker-compose.yml`, `.gitignore`, `scripts/_lib.sh`, `scripts/restauration.sh`, `sauvegardes/`, `mu-plugins/mailpit-smtp.php`) sans l'accord du responsable du dépôt.
