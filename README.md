# Cahier de mathematiques Seconde

Ce projet genere :

- un PDF complet du cahier
- un PDF pour un chapitre seul

## Structure

- `second-complet.tex` : point d'entree du PDF complet
- `tex/preamble.tex` : preambule commun
- `tex/frontmatter/titlepage.tex` : page de garde et sommaire
- `tex/chapters/order.tex` : ordre des chapitres pour le PDF complet
- `tex/chapters/*.tex` : contenu des chapitres
- `tex/backmatter/bilan.tex` : bilan final
- `chapter-*.tex` : points d'entree pour compiler un chapitre seul
- `chapter-template.tex` : template commun des compilations de chapitre
- `latexmkrc` : configuration de compilation LaTeX
- `Makefile` : commandes de build

## Compilation

Compiler le PDF complet :

```sh
make pdf
```

Compiler un chapitre seul :

```sh
make chapter CHAPTER=nombres-et-calculs
```

Exemples :

```sh
make chapter CHAPTER=equations-et-inequations
make chapter CHAPTER=probabilites
make chapter CHAPTER=vecteurs
```

## Chapitres disponibles

- `nombres-et-calculs`
- `equations-et-inequations`
- `fonctions-generalites`
- `fonctions-affines`
- `fonctions-reference`
- `statistiques-descriptives`
- `probabilites`
- `vecteurs`
- `geometrie-analytique`
- `tableaux-de-signes`
- `geometrie-plane`

## Modifier l'ordre du PDF complet

L'ordre du document complet est defini dans `tex/chapters/order.tex`.

Pour changer l'ordre des chapitres dans le PDF complet, il suffit de modifier ce fichier.

## Nettoyage

Nettoyer les fichiers temporaires :

```sh
make clean
```

Supprimer tous les fichiers generes :

```sh
make distclean
```

## Compilation continue

Lancer une recompilation automatique du PDF complet :

```sh
make watch
```
