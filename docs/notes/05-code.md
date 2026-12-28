---
tags: [neovim, note]
---
# 05 - Code

Index : [[00-index]] · Spec : [[specs/05-code|05-code]] · Précédente : [[notes/04-syntaxe|04-syntaxe]]

## Concepts

- **LSP** : un serveur par langage (vtsls, gopls...) qui comprend le projet. Neovim est le client : `vim.lsp.enable('nom')` suffit, les réglages viennent de `lsp/nom.lua` (nvim-lspconfig) fusionnés avec `after/lsp/nom.lua` (les miens).
- **Vue** : vue_ls gère le HTML/CSS du `.vue`, vtsls le TypeScript grâce au plugin `@vue/typescript-plugin`. Deux serveurs, donc `++` dans la barre.
- **Mason** n'installe un outil que si sa commande est introuvable (`vim.fn.executable`). jdtls vient de Homebrew tant que Mason ne sait pas l'installer.
- **Complétion native** : `autocomplete` et `complete = 'o'` (l'omnifunc du LSP), réglés par buffer dans `LspAttach` avec `vim.bo[buf]`. `vim.o` = toute la session, `vim.bo` = un buffer.
- **Formatage** : conform lance Prettier pour le front, sinon le serveur LSP (`lsp_format = 'fallback'`), avant chaque `:w`.
- **Diagnostics** : 4 niveaux (E, W, I, H), un signe dans la marge, le compte en couleur dans la barre (`vim.diagnostic.status()`).
- **Plugins** : mini.pairs (paires), nvim-ts-autotag (balises), trouble sur la branche `main` (la v3.7.1 plante avec Neovim 0.12).

## Raccourcis

| Raccourci | Action | Origine |
| --- | --- | --- |
| `K` | Doc du symbole (bouger le curseur ferme la popup) | natif |
| `gd` | Aller à la définition | ajouté |
| `grn` / `gra` / `grr` / `gri` | Renommer / actions / références / implémentation (taper vite) | natif |
| `]d` / `[d` | Erreur suivante / précédente | natif |
| `<leader>d` | Message de l'erreur de la ligne | ajouté |
| `<leader>xx` / `<leader>xb` | Erreurs du projet / du fichier (trouble) | ajouté |
| `<leader>cf` | Formater sans sauvegarder | ajouté |
| `<C-n>` / `<C-p>` / `<C-y>` | Naviguer / accepter dans le menu de complétion | natif |

Barre de statut : `󰰎 +` = un serveur LSP attaché (un `+` par serveur) ; `[+]` après le nom = modifications non sauvegardées.

## Aide

`:help lsp-quickstart` · `:help lsp-config-merge` · `:help lsp-defaults` · `:help ins-autocompletion` · `:help lua-guide-options` · `:help vim.diagnostic.status()` · `:help conform` · `:help MiniPairs.config` · `:help trouble`
