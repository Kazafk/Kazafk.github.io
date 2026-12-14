# CLAUDE.md — Portfolio Kazafk

Contexte projet pour Claude Code. Lis ce fichier avant toute modification.

## Vue d'ensemble

Portfolio personnel mono-page, hébergé sur **GitHub Pages** à l'adresse
`https://kazafk.github.io`. Site **100 % statique, sans build** : un seul
fichier `index.html` contient tout le HTML, le CSS et le JS (inline).

Thème visuel actuel : **« maps, sand & stones »** — esthétique cartographique,
palette sable / terre cuite / pierre. L'accueil est une **carte topographique
interactive** dont chaque sommet est un projet.
(L'ancien thème était un terminal IBM 3270 vert phosphore ; il a été remplacé.)

## Structure du dépôt

```
/
├── index.html      # tout le site (HTML + CSS + JS inline)
├── README.md       # présentation publique du dépôt
└── CLAUDE.md       # ce fichier
```

Pas de `package.json`, pas de bundler, pas de framework. Dépendances chargées
par CDN dans `<head>` : GSAP + ScrollTrigger (`cdn.jsdelivr.net`) et les
polices Google (`Fraunces`, `JetBrains Mono`).

## Anatomie de `index.html`

Le `<body>` a 3 sections : `#hero` (la carte interactive), `#projects` (la
légende) et `#footer`. Principe : **chaque dépôt est un sommet de la carte**.
Le `<script>` inline final contient, dans l'ordre :

1. **`(function summits())`** — défilé des sommets de France dans l'en-tête.
   - Tableau `S` : `[nom, latitude, longitude, altitude_m]`, **56 entrées**
     (Wikipédia, proéminence ≥ 1000 m).
   - Rotation toutes les 3,8 s avec fondu (opacité sur `#summit-cycle`).

2. **Données** — dépôts, massifs, descriptions.
   - `MASSIFS` : les familles de projets (nom, couleur, centre `(u, v)` normalisé).
   - `REPO_META` : par dépôt, le massif de rattachement et la description FR.
     **Ajouter une entrée ici pour chaque nouveau dépôt** ; sans entrée, il
     tombe dans `DEFAULT_MASSIF` avec sa description GitHub.
   - `loadRepos()` : `GET api.github.com/users/Kazafk/repos` (non authentifié,
     ~60 req/h par IP), forks exclus, cache `sessionStorage` d'1 h. En cas
     d'échec, repli sur `SNAPSHOT` (instantané embarqué, à rafraîchir de temps
     en temps).
   - `repoDemo()` / `canEmbed()` : URL de démo ; l'aperçu en `<iframe>` n'est
     autorisé que pour nos propres GitHub Pages, jamais pour la page elle-même.
   - `escapeHTML()` + `safeUrl()` : toujours les utiliser pour toute donnée API
     injectée dans le DOM (protection XSS / liens). **Ne pas régresser là-dessus.**

3. **`MapView`** — la carte, sur `<canvas id="topo-canvas">`.
   - Champ scalaire = gaussiennes des sommets (`peaks`) + socles de massif
     (`bases`) + ondulation sinus + bosse sous le curseur.
   - Altitude d'un sommet : `amp` = taille du dépôt (log) + activité récente
     (`pushed_at`). `staticField()` est la source des altitudes affichées.
   - `layout()` : le plus haut sommet au centre du massif, les autres en
     spirale ; carte 1200 × 800 unités, retournée en portrait sur mobile.
   - Échelle : 1 unité = 10 m ; `ISO_STEP = 0.12` ↔ 100 m.
   - Caméra `cam {x, y, z}` + `safeRect()` (zone d'écran libre, hors titre et
     fiche) ; `flyTo()` anime le vol vers un sommet.
   - Tracé : **marching squares** (`drawContours`), carroyage kilométrique
     ancré à la carte, noms de massifs, ~30 fps, pause hors écran.
   - Les sommets sont des `<button class="mk">` dans `#map-markers`, replacés à
     chaque image : survol, focus clavier et clic sont donc natifs.
   - Interactions : glisser, boutons + / − / recentrer, double-clic,
     Ctrl + molette. `touch-action: pan-y` : au doigt, le défilement vertical
     de la page reste prioritaire.
   - `prefers-reduced-motion` : pas d'ondulation ni de vol animé.

4. **Interface** — `renderPanel()` (fiche du sommet dans `#summit-panel` :
   description, liens, aperçu de la démo, « Sommet suivant ») et
   `renderLegend()` (cartes groupées par massif dans `#legend`, avec
   « Voir sur la carte »). La légende sert aussi de repli clavier / mobile.

## Design system (tokens dans `:root`)

| Token            | Hex       | Usage                          |
|------------------|-----------|--------------------------------|
| `--paper`        | `#E7CDA6` | fond sable clair               |
| `--paper-deep`   | `#DBB988` | fond sable dense               |
| `--sand-line`    | `#C79A6A` | bordures, lignes topo claires  |
| `--terracotta`   | `#B5532A` | accent principal               |
| `--terra-soft`   | `#C2603A` | accent secondaire              |
| `--rust`         | `#8E3B1C` | terre brûlée, courbes maîtresses |
| `--stone`        | `#5A3A23` | texte secondaire               |
| `--ink`          | `#3A2415` | texte principal, boutons pleins |
| `--glacier`      | `#6F8C86` | accent froid (réservé/eau)     |

Typographie : **Fraunces** (serif éditorial) pour titres/corps, **JetBrains Mono**
pour tout l'habillage technique (coordonnées, stats, labels, échelle).

## Conventions

- Tout reste **dans un seul fichier** (`index.html`). Ne pas éclater en
  fichiers séparés sans demande explicite.
- Langue de l'interface : **français**.
- Stockage : seulement le cache `sessionStorage` de l'API ; rester sans dépendance lourde.
- Garder l'accessibilité : contrastes suffisants, `rel="noopener noreferrer"`
  sur les liens externes, `prefers-reduced-motion` à considérer si on enrichit
  les animations.
- Échapper systématiquement les données externes (voir `escapeHTML`/`safeUrl`).

## Aperçu local

Aucune compilation. Pour servir en local :

```bash
python3 -m http.server 8000
# puis ouvrir http://localhost:8000
```

(ou simplement ouvrir `index.html` dans un navigateur — l'API GitHub et les CDN
nécessitent une connexion réseau.)

## Déploiement

GitHub Pages sert la branche `master` à la racine. Tout push sur `master` met le
site à jour automatiquement.

```bash
git add index.html README.md CLAUDE.md
git commit -m "Refonte thème maps/sand/stones + sommets de France"
git push origin master
```

## Pistes / TODO possibles

- [ ] Passeport à tampons : garder trace des sommets visités.
- [ ] Figer aussi le défilé des sommets de France en `prefers-reduced-motion`.
- [ ] Pincer pour zoomer au doigt.
- [ ] Bouton thème clair « parchemin » / sombre « nuit désert » (variantes de palette).
- [ ] Réintroduire en option les filtres par langage (retirés volontairement).
- [ ] `<meta>` Open Graph + image de prévisualisation dédiée.
- [ ] Mini rose des vents dans un coin du cadre du hero.

## Notes de données

- Sommets : 56 entrées issues de Wikipédia (proéminence ≥ 1000 m). Si la liste
  évolue, mettre à jour le tableau `S` dans le module `summits` — format
  `[nom, lat, lon, alt_m]`, coordonnées décimales.
- Le Mont Blanc est listé à **4806 m** (valeur Wikipédia de la page source).
