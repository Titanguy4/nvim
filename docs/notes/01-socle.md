---
tags: [neovim, note]
étape: 01
---
# 01 - Socle : ce que j'ai appris

Spec : [[specs/01-socle|01-socle]] · Index : [[00-index]]

## Concepts

- **Chargement** : Neovim lit `init.lua`. `require('config.options')` charge `lua/config/options.lua` (les points remplacent les `/`, et le dossier `lua/` est implicite). → `:help lua-module-load`
- **Options** : `vim.o.nom = valeur` est l'équivalent Lua de `:set nom=valeur`. `vim.g` contient les variables globales, comme `mapleader`. On vérifie une valeur avec `:set nom?`, et `:verbose set nom?` indique le fichier qui l'a définie. → `:help vim.o`, `:help options`
- **Raccourcis** : `vim.keymap.set(mode, touche, action, { desc = ... })`. Le mode `'x'` correspond au mode visuel seul. `:map <` liste les raccourcis de cette touche. → `:help vim.keymap.set()`, `:help map-modes`
- **Autocommandes** : du code qui se lance sur un événement, comme `TextYankPost` ou `BufReadPost`. On les range dans un `augroup` avec `clear = true` pour éviter les doublons quand on recharge le fichier. `:autocmd config` les liste. → `:help nvim_create_autocmd()`, `:help autocmd-events`
- **Shada** : ce fichier garde l'historique, les registres et la dernière position du curseur dans chaque fichier (la marque `"`). Attention : par défaut, rien n'est mémorisé pour les fichiers sous `/tmp`. → `:help shada`, `:help 'shada'`

## Raccourcis

| Touche | Action | Source |
| --- | --- | --- |
| `<` / `>` (visuel) | Indente et garde la sélection | ma config |
| `Ctrl-L` | Efface le surlignage de recherche | Neovim |
| `Ctrl-w h/j/k/l` | Change de fenêtre | Neovim |
| `gcc` / `gc` | Commente / décommente | Neovim |
| `Y` | Copie jusqu'à la fin de la ligne | Neovim |

## Pour aller plus loin

- `:help default-mappings` : tout ce que Neovim fournit sans configuration.
- `:help last-position-jump` : la recette d'origine (en Vimscript) de ma restauration de position.
- `:help vim.hl.on_yank()` : les options du surlignage (couleur, durée).
