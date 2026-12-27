# CLAUDE.md — Portfolio Kazafk

Contexte projet pour Claude Code. Lis ce fichier avant toute modification.

## Vue d'ensemble

Portfolio personnel mono-page, hébergé sur **GitHub Pages** à l'adresse
`https://kazafk.github.io`. Site **100 % statique, sans build** : un seul
fichier `index.html` contient tout le HTML, le CSS et le JS (inline).

Thème visuel actuel : **« mur d'affiches »** — une affiche géométrique par projet,
bord à bord, dans une palette commune. (Thèmes précédents : terminal IBM 3270,
puis « maps, sand & stones » ; visibles dans l'historique git.)

## Structure du dépôt

```
/
├── index.html      # tout le site (HTML + CSS + JS inline)
├── README.md       # présentation publique du dépôt
└── CLAUDE.md       # ce fichier
```

Pas de `package.json`, pas de bundler, pas de framework. Dépendances chargées
dans `<head>` : uniquement la police Google `Bricolage Grotesque`.

## Anatomie de `index.html`

1. **En-tête** — le nom KAZAFK dessiné en SVG (une forme par lettre), puis une
   ligne de présentation et le lien GitHub.
2. **Mur `#wall`** — grille CSS de 4 colonnes (2 sous 760 px), sans espace.
   Chaque projet est un `<li class="poster …" data-repo="nom-du-depot">` avec un
   SVG inline et un `.label` (titre + sous-titre court).
   - Formats : `one` (1×1, viewBox 320×320), `wide` (2×1, 640×320),
     `tall` (1×2, 320×640), `big` (2×2, 640×640).
   - Les 11 affiches occupent exactement 20 cases, soit 5 rangées pleines.
     Garder un total multiple de 4 si on en ajoute ou change un format.
   - Tailles de texte en `cqi` (relatives à l'affiche) ; `--title` règle le titre.
3. **Script `initPosters(wall)`** — rend chaque affiche interactive.
   - `SCENES` : une fonction par dépôt (clé = `data-repo` en minuscules) qui
     renvoie `move(x, y)` (pointeur en unités du viewBox), `leave()` (retour au
     repos) et `demo: [cx, cy, rx, ry]`.
   - Le survol, ou la démo, pose la classe `.on` sur l'affiche ; les animations
     purement CSS s'y accrochent (`.on .jaw`, `.on .leaf`, `.on .drop`…).
   - Clavier et tactile : `playDemo()` promène un pointeur virtuel sur l'ellipse
     `demo` (au focus, ou à l'entrée dans l'écran sans survol possible).
   - `.pupil` + `data-eye="x y amplitude"` : yeux qui suivent la souris partout.
   - Rien ne bouge si `prefers-reduced-motion` est actif. L'affiche reste un lien.
4. **Script `autoPosters()`** — appelle l'API GitHub (non authentifiée, ~60 req/h
   par IP) et ajoute une affiche générée pour tout dépôt public sans
   `data-repo` correspondant, puis complète la rangée avec des affiches muettes.
   Si l'API échoue, les affiches dessinées restent en place.
   - `HIDDEN` : dépôts volontairement absents du mur (en minuscules).
   - Données API insérées par `textContent` et `safeUrl()` seulement, jamais en
     HTML (protection XSS / liens). **Ne pas régresser là-dessus.**

Pour dessiner l'affiche d'un nouveau projet : copier un `<li>`, renseigner
`data-repo` ; l'affiche automatique disparaît d'elle-même.

## Design system (tokens dans `:root`)

| Token      | Hex       |
|------------|-----------|
| `--ink`    | `#111111` |
| `--white`  | `#FFFFFF` |
| `--red`    | `#F03A24` |
| `--blue`   | `#1F4BFF` |
| `--yellow` | `#FFC815` |
| `--pink`   | `#FF9EC4` |
| `--green`  | `#0B6B45` |
| `--mint`   | `#1FC07A` |
| `--sky`    | `#9AD4FF` |

Les SVG et `THEMES` (JS) reprennent ces valeurs en dur. Texte blanc seulement sur
`ink`, `blue` et `green` ; texte `ink` ailleurs. Éviter deux fonds identiques côte à côte.

## Conventions

- Tout reste **dans un seul fichier** (`index.html`). Ne pas éclater en
  fichiers séparés sans demande explicite.
- Langue de l'interface : **français**.
- Pas d'`localStorage`/`sessionStorage` requis ; rester sans dépendance lourde.
- Garder l'accessibilité : contrastes suffisants, `rel="noopener noreferrer"`
  sur les liens externes, `prefers-reduced-motion` à considérer si on enrichit
  les animations.
- Données externes : `textContent` et `safeUrl()` uniquement.

## Aperçu local

Aucune compilation. Pour servir en local :

```bash
python3 -m http.server 8000
# puis ouvrir http://localhost:8000
```

(ou simplement ouvrir `index.html` dans un navigateur — l'API GitHub et la police
nécessitent une connexion réseau.)

## Déploiement

GitHub Pages sert la branche `master` à la racine. Tout push sur `master` met le
site à jour automatiquement.

```bash
git add index.html README.md CLAUDE.md
git commit -m "Description courte"
git push origin master
```

## Pistes / TODO possibles

- [ ] Cache léger de l'API GitHub (ex. `sessionStorage`, TTL court).
- [ ] Image de prévisualisation Open Graph dédiée.
