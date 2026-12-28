---
tags: [neovim, spec]
statut: faite   # brouillon | validée | faite
---
# 05 - Code

Index : [[00-index]] · Précédente : [[specs/04-syntaxe|04-syntaxe]]

## Ce que je veux

- Erreurs, définition, références, renommage pour JS, TS, Vue, Java, Go, Rust (LSP), et Lua pour cette config.
- Une complétion qui s'ouvre toute seule pendant la frappe.
- Le fichier formaté à chaque sauvegarde.
- Le nombre d'erreurs du fichier, en couleur, dans la barre de statut.
- Un panneau qui liste les erreurs de tout le projet.
- Guillemets, parenthèses, crochets et balises HTML fermés automatiquement.
- Serveurs et formateurs installés seuls au premier lancement, comme `tree-sitter-cli`.

## Pourquoi

- Treesitter connaît la syntaxe d'un fichier ; le LSP comprend le projet (types, imports, autres fichiers).
- Formater à la sauvegarde : plus de discussion sur le style, ni de diff de pure mise en forme.

## Choix retenu, et l'alternative écartée

Neovim 0.12 fournit déjà le client LSP (`vim.lsp.enable()`), la complétion (`vim.lsp.completion`), les snippets et la commande de formatage. Il manque :

| Plugin | Rôle |
| --- | --- |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | Fournit seulement les réglages par défaut de chaque serveur (commande, racine du projet). |
| [conform.nvim](https://github.com/stevearc/conform.nvim) | Formatage à la sauvegarde : Prettier pour le front, le serveur LSP pour le reste. |
| [mini.pairs](https://github.com/nvim-mini/mini.pairs) | Ferme `(`, `[`, `{`, `"`, `'`, `` ` `` en insertion. Même famille que mini.icons et mini.statusline. |
| [trouble.nvim](https://github.com/folke/trouble.nvim) | Panneau des erreurs, groupées par fichier, mis à jour en direct. |
| [nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag) | Ferme et renomme les balises (HTML, Vue, TSX), grâce aux parsers treesitter de l'étape 4. |

Outils installés par Mason (déjà présent) :

| Langage | Serveur | Formateur |
| --- | --- | --- |
| JS, TS, Vue | `vtsls` + `vue-language-server` | `prettier` |
| Java | `jdtls` | jdtls |
| Go | `gopls` | gopls |
| Rust | `rust-analyzer` | rustfmt (via rust-analyzer) |
| Lua (cette config) | `lua-language-server` | — |

- Complétion native, déclenchée automatiquement dans les buffers qui ont un serveur ; `<C-y>` accepte, `<C-n>`/`<C-p>` naviguent.
- Erreurs : un signe dans la marge, le message à la demande (`<leader>d`).
- Barre de statut : la section diagnostics de mini.statusline (grise) est remplacée par `vim.diagnostic.status()` (natif, `E:1 W:3` en couleur).
- Prérequis hors Neovim : `brew install go rustup` (Java 21+ pour jdtls, déjà là).

Écartés :
- **blink.cmp** / nvim-cmp : plus de fonctions (recherche floue, sources multiples), mais la complétion native suffit pour commencer.
- **mason-lspconfig** : même travail que les dix lignes de l'étape 4, en plus opaque.
- **nvim-jdtls** : Java avancé (debug, tests) ; jdtls de base suffit.
- **Liste quickfix** (`vim.diagnostic.setqflist()`) ou **telescope** (`builtin.diagnostics`) au lieu de trouble : sans plugin de plus, mais pas de panneau qui se met à jour seul.
- **nvim-autopairs** : plus de règles et d'options que mini.pairs, inutiles ici.
- **Formater uniquement par le LSP** : vtsls et vue-language-server formatent mal comparé à Prettier.

## Raccourcis

Natifs (`:help lsp-defaults`) : `K` doc, `grn` renommer, `gra` actions, `grr` références, `gri` implémentation, `gO` symboles, `<C-s>` signature (insertion), `[d`/`]d` erreur précédente/suivante.

Ajoutés :

| Raccourci | Action |
| --- | --- |
| `gd` | Aller à la définition |
| `<leader>d` | Afficher l'erreur de la ligne (popup) |
| `<leader>xx` | Ouvrir/fermer le panneau des erreurs du projet (trouble) |
| `<leader>xb` | Ouvrir/fermer le panneau des erreurs du fichier (trouble) |
| `<leader>cf` | Formater sans sauvegarder |

## Comment je vérifie que ça marche

1. `nvim --headless +qa` sans erreur ; `:checkhealth vim.lsp` montre le serveur attaché dans un `.ts`.
2. Dans un `.ts`, une erreur de type met un signe dans la marge, `<leader>d` affiche le message ; `gd` saute à la définition.
3. En tapant `console.`, le menu de complétion s'ouvre seul ; pas de menu dans `<leader>ff`.
4. Dans un `.vue`, la complétion fonctionne dans `<script>` et `<template>`.
5. Un `.ts` mal indenté est reformaté par Prettier à `:w`.
6. Avec une erreur, la barre de statut affiche `E:1` en rouge ; `<leader>xx` ouvre le panneau, qui se vide quand l'erreur est corrigée.
7. Taper `(` donne `()` ; dans un `.vue`, taper `<div>` ajoute `</div>`.

## Hors périmètre

- ESLint (une ligne à ajouter plus tard).
- L'aide aux raccourcis (mini.clue) : étape 05b.
- Debug (DAP), tests.
- Recherche LSP dans telescope (`<leader>fs`...).
