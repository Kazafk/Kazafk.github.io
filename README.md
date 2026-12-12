# Kazafk — Portfolio

Portfolio personnel mono-page, hébergé sur **GitHub Pages** :
👉 **https://kazafk.github.io**

Thème **« maps, sand & stones »** : esthétique cartographique, palette sable /
terre cuite / pierre. L'accueil est une **carte topographique interactive** :
chaque projet est un sommet, regroupé par massif (eaux, sociétés, jeux, outils),
et son altitude reflète la taille et l'activité du dépôt. On glisse, on zoome,
on clique un sommet pour ouvrir sa fiche et sa démo. Les projets sont chargés
depuis l'**API GitHub**, avec un instantané de secours.

## Stack

- HTML / CSS / JS **vanilla**, tout en un seul fichier (`index.html`)
- [GSAP](https://gsap.com/) + ScrollTrigger (animations, via CDN)
- Polices : [Fraunces](https://fonts.google.com/specimen/Fraunces) + [JetBrains Mono](https://fonts.google.com/specimen/JetBrains+Mono)
- Aucune étape de build

## Développement local

```bash
python3 -m http.server 8000
# http://localhost:8000
```

## Déploiement

Push sur `master` → GitHub Pages publie automatiquement.

## Structure

```
index.html   # site complet (HTML + CSS + JS inline)
README.md    # ce fichier
CLAUDE.md    # contexte projet pour Claude Code
```

## Crédits données

Liste des sommets : [Wikipédia — Liste des sommets de France les plus proéminents](https://fr.wikipedia.org/wiki/Liste_des_sommets_de_France_les_plus_pro%C3%A9minents).
