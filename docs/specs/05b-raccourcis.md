---
tags: [neovim, spec]
statut: faite   # brouillon | validée | faite
---
# 05b - Aide aux raccourcis

Index : [[00-index]] · Précédente : [[specs/05-code|05-code]]

## Ce que je veux

- Après une touche de début (`<leader>`, `g`, `[`...), une fenêtre liste les touches suivantes possibles, avec leur description.
- Plus de raccourci raté parce que j'ai tapé trop lentement (`grn`).

## Pourquoi

- Les raccourcis s'accumulent (`<leader>f…`, `<leader>x…`, `gr…`, `]d`...) : impossible de tous les retenir.
- Le champ `desc` de chaque raccourci sert enfin à quelque chose.

## Choix retenu, et l'alternative écartée

Neovim n'a pas d'équivalent : `<leader>fk` (telescope) cherche un raccourci, mais il faut savoir quoi chercher.

| Plugin | Rôle |
| --- | --- |
| [mini.clue](https://github.com/nvim-mini/mini.clue) | Fenêtre d'aide après une touche de début. Même famille que mini.icons, mini.statusline, mini.pairs. Ne dépend pas de `'timeoutlen'` : il attend la touche suivante sans limite. |

- Touches de début : `<leader>`, `g`, `z`, `[`, `]`, `<C-w>` (normal et visuel quand ça a un sens).
- Descriptions des touches natives (`g`, `z`, `<C-w>`) : fournies par mini.clue.
- Fenêtre affichée après un court délai, pour ne pas gêner quand je connais le raccourci.

Écarté :
- **which-key.nvim** : le plus connu, plus d'options ; moins actif (dernier commit en octobre 2025) et plus de réglages à comprendre.

## Raccourcis

Aucun nouveau. Dans la fenêtre : `<BS>` revient en arrière, `<Esc>` annule.

## Comment je vérifie que ça marche

1. `nvim --headless +qa` sans erreur.
2. `<leader>` puis attendre : la fenêtre liste `f`, `x`, `d`, `e`, `c`... ; `<leader>f` liste les recherches telescope.
3. Dans un fichier avec LSP, `gr` puis attendre : `n`, `a`, `r`, `i` s'affichent ; `grn` tapé lentement renomme.
4. `]` affiche `d` (erreur suivante) ; `<C-w>` affiche les commandes de fenêtre.

## Hors périmètre

- Registres (`"`, `<C-r>`) et marques (`'`, `` ` ``).
- Regrouper les raccourcis sous des titres (« Recherche », « Erreurs ») : à voir à l'usage.
