---
tags: [neovim, note]
---
# 05b - Aide aux raccourcis

Index : [[00-index]] · Spec : [[specs/05b-raccourcis|05b-raccourcis]] · Précédente : [[notes/05-code|05-code]]

## Concepts

- **mini.clue** : après une touche de début (`triggers`), une fenêtre liste les touches suivantes. Le texte vient du champ `desc` de chaque raccourci ; pour les commandes natives (`gg`, `zc`, `<C-w>v`), de `gen_clues`.
- **Plus de `'timeoutlen'`** : mini.clue attend la touche suivante sans limite. `grn` tapé lentement marche.
- **Chargé en dernier** (`init.lua`) : ses déclencheurs sont des raccourcis ; créés après les autres, ils ne les cachent pas.
- **Fenêtre** : `delay = 500` (ms avant de l'afficher), `width = 'auto'` (largeur selon le texte, au lieu de 30 colonnes qui coupent).
- Les raccourcis natifs du LSP (`grn`...) n'ont pas de `desc` : la fenêtre affiche le nom de la fonction (`vim.lsp.buf.rename()`).

## Raccourcis

| Touche de début | Ce que la fenêtre liste |
| --- | --- |
| `<leader>` | Mes raccourcis (`f` recherche, `x` trouble, `d` erreur, `e` arbre, `c` formater) |
| `g` / `gr` | Commandes `g` natives / actions LSP |
| `z` | Repli, défilement |
| `[` / `]` | Précédent / suivant (erreurs, buffers, quickfix) |
| `<C-w>` | Fenêtres |

Dans la fenêtre : `<BS>` revient en arrière, `<Esc>` annule, `<C-d>` / `<C-u>` font défiler.

## Aide

`:help MiniClue-key-query-process` · `:help MiniClue-examples` · `:help MiniClue.config` · `:help MiniClue.gen_clues`
