---
tags: [neovim, note]
étape: 04
---
# 04 - Syntaxe : ce que j'ai appris

Spec : [[specs/04-syntaxe|04-syntaxe]] · Index : [[00-index]]

## Concepts

- **Parser** : programme propre à un langage qui transforme le texte en **arbre de syntaxe** (fonctions, paramètres, blocs...). Chaque élément de l'arbre est un **nœud**. `:InspectTree` affiche l'arbre. → `:help treesitter`
- **Treesitter** : moteur intégré à Neovim qui construit cet arbre et le tient à jour pendant la frappe. La coloration (`vim.treesitter.start()`) et le repli (`vim.treesitter.foldexpr()`) s'en servent. → `:help treesitter-highlight`
- **Requêtes** (`queries/<langage>/*.scm`) : disent quoi colorer ou replier dans l'arbre. Fournies par nvim-treesitter. → `:help treesitter-query`
- **Injection** : un parser délègue une partie du fichier à un autre (le `<script>` d'un `.vue` au parser `typescript`). → `:help treesitter-language-injections`
- **nvim-treesitter (branche `main`)** : installe seulement parsers et requêtes ; c'est la config qui active les fonctions. Il compile avec la commande `tree-sitter`, installée par **Mason** dans `~/.local/share/nvim/mason`, visible seulement depuis Neovim. → `:help nvim-treesitter`, `:help mason.nvim`
- **Type de fichier ≠ parser** : `typescriptreact` utilise le parser `tsx`, `jsonc` le parser `json`. `vim.treesitter.language.get_lang()` fait la traduction. → `:help vim.treesitter.language.get_lang()`
- **Lua, fonction de rappel** : on passe une fonction qui sera appelée plus tard (`registre.refresh(function() ... end)`). `vim.schedule_wrap()` la fait tourner dans la boucle principale de Neovim. → `:help vim.schedule_wrap()`
- **Lua, vrai et faux** : seuls `nil` et `false` sont faux ; `0` est vrai, d'où `vim.fn.executable(...) == 1`. → `:help lua-truthy`
- **Lua, `:`** : `objet:methode(x)` = `objet.methode(objet, x)`.
- **Options** : `vim.wo[0][0]` règle une option de fenêtre pour le buffer courant seulement ; `vim.opt.fillchars:append(...)` ajoute à une option-liste sans l'écraser. → `:help vim.wo`, `:help vim.opt`
- **Repli** : `foldtext = ''` affiche la première ligne du bloc avec ses couleurs ; `foldlevelstart = 99` ouvre les fichiers dépliés. → `:help 'foldtext'`, `:help fold-commands`

## Raccourcis utiles (natifs, aucun ajouté)

| Raccourci | Action |
| --- | --- |
| `an` / `in` (visuel) | Agrandir / réduire la sélection au nœud parent / enfant |
| `zo` / `zc` | Ouvrir / fermer un niveau de repli |
| `zO` / `zC` | Ouvrir / fermer tous les niveaux (sous le curseur ou dans la sélection) |
| `zR` / `zM` | Tout déplier / tout replier |

Commandes : `:Inspect`, `:InspectTree`, `:TSUpdate`, `:Mason`, `:checkhealth nvim-treesitter`.
