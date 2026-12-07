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

- **Qui : ____**
- **Objectif** : produire une sauvegarde de démonstration versionnée, puis la restaurer sur une stack neuve, **sur la machine d'un autre membre** que celui qui l'a produite.
- **Partie du sujet** : sauvegarde et restauration (partie 7).
- **Critères vérifiables** :
  - `scripts/sauvegarde.sh demo` produit `sauvegardes/demo/base-AAAA-MM-JJ.sql` et `sauvegardes/demo/medias-AAAA-MM-JJ.tar.gz` ;
  - un autre membre clone le dépôt, crée son `.env`, lance `scripts/restauration.sh sauvegardes/demo/base-AAAA-MM-JJ.sql` et obtient la boutique complète (produits, images, pages) ;
  - après la restauration, le mot de passe administrateur est celui de la base importée, pas celui de votre `.env`. Réinitialisez-le sans le taper dans la ligne de commande (il resterait dans l'historique du shell) : `docker compose run --rm cli wp user update <identifiant WP_ADMIN_USER de votre .env> --prompt=user_pass` (sans `-T` : WP-CLI vous demande le mot de passe au clavier). La saisie s'affiche à l'écran : pas de capture ni de partage d'écran à ce moment ;
  - le README contient un paragraphe sur la sauvegarde nocturne (tâche cron) et la copie vers un stockage distant (jamais seulement sur le disque du site).
- **⚠ BLOQUANT avant tout commit de la sauvegarde** :
  - la base contient la **clé secrète Stripe de test** (réglages de l'extension Stripe), les éventuelles clés API REST WooCommerce (`ck_`/`cs_`) et les webhooks de test. La sauvegarde de démo versionnée doit en être purgée, ainsi que de tout compte réel ;
  - le compte administrateur de la sauvegarde de démo doit avoir un **mot de passe de démo**, pas le vôtre : son empreinte (hash) serait versionnée avec la base. Changez-le avant l'export (même commande `--prompt=user_pass` que ci-dessus ; la saisie s'affiche à l'écran : pas de capture ni de partage d'écran à ce moment) ;
  - la purge se fait **dans la base, avant l'export**, jamais en modifiant le fichier SQL :
    1. `docker compose run --rm -T cli wp option delete woocommerce_stripe_settings` ;
    2. clés API REST : WooCommerce › Réglages › Avancé › API REST › « Révoquer » sur chaque clé ;
    3. webhooks de test : `docker compose run --rm -T cli wp wc webhook list --user=<identifiant WP_ADMIN_USER de votre .env>`, puis `docker compose run --rm -T cli wp wc webhook delete <id> --force=true --user=<identifiant WP_ADMIN_USER de votre .env>` pour chacun ;
    4. passez le compte administrateur sur le mot de passe de démo : `docker compose run --rm cli wp user update <identifiant WP_ADMIN_USER de votre .env> --prompt=user_pass` ;
    5. `scripts/sauvegarde.sh demo` ;
    6. rejouez `scripts/setup-vente.sh` pour remettre Stripe sur votre propre stack ;
    7. remettez votre propre mot de passe administrateur (même commande `--prompt=user_pass`), sinon le `WP_ADMIN_PASSWORD` de votre `.env` ne fonctionne plus ;
  - vérifiez avant commit : `grep -nE "sk_test|pk_test|rk_test|whsec_|(ck|cs)_[0-9a-f]{40}" sauvegardes/demo/*.sql` et `tar -xzOf sauvegardes/demo/medias-AAAA-MM-JJ.tar.gz | grep -aE "sk_test|pk_test|rk_test|whsec_"` ne doivent rien renvoyer (si le `.sql` est compressé, utilisez `zgrep`). Le motif `(ck|cs)_[0-9a-f]{40}` vise les vraies clés : un simple `ck_` trouverait aussi `_stock_status`. Le `git grep` du sujet (`ck_|cs_|password|DB_PASSWORD`) **ne détecte pas** les préfixes Stripe ;
  - après le commit, rejouez le `git grep -nE "ck_|cs_|password|DB_PASSWORD"` du sujet : il remontera des lignes de `sauvegardes/demo/` (`_stock_status` sur les produits, noms d'options contenant `password`…). Justifiez chacune dans la PR (fausse alerte, aucun secret) ;
  - `scripts/restauration.sh` devra aussi réinstaller l'extension `woocommerce-gateway-stripe` (aujourd'hui il ne réinstalle que WooCommerce et Create Block Theme) : ce fichier est protégé, ne le modifiez qu'avec l'accord du responsable du dépôt ;
  - le changement d'adresse se fait toujours par `wp search-replace`, **jamais** en modifiant le fichier SQL (données sérialisées).
- **Fichiers concernés** : `scripts/sauvegarde.sh`, `scripts/restauration.sh`, `sauvegardes/demo/`, `README.md` (paragraphe sauvegarde). `scripts/restauration.sh`, `sauvegardes/`, `docker-compose.yml`, `.gitignore` et `scripts/_lib.sh` sont **protégés** : modification seulement avec l'accord du responsable du dépôt.
- **Dépendances** : catalogue et vente (déjà sur `main`) ; idéalement après T-004, pour que la sauvegarde contienne une commande.
- **Branche proposée** : `feat/sauvegarde-demo`.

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
