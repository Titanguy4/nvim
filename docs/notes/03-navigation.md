---
tags: [neovim, note]
étape: 03
---
# 03 - Navigation : ce que j'ai appris

Specs : [[specs/03-navigation|03-navigation]], [[specs/03b-projets|03b-projets]] · Index : [[00-index]]

## Concepts

- **Dépendances avec `vim.pack`** : il n'y a pas de champ `dependencies` comme dans lazy.nvim. Une dépendance (`plenary`, `nui`) est un plugin comme un autre, ajouté dans la même liste `vim.pack.add`. → `:help vim.pack`
- **Versions** : `version = vim.version.range('3')` installe le dernier tag `3.x`, et `range('*')` le dernier tag tout court. Le lockfile note la plage choisie. → `:help vim.version.range()`, `:help vim.pack.Spec`
- **Autocommande** : une fonction lancée quand un événement se produit. `vim.api.nvim_create_autocmd('PackChanged', { callback = ... })` ; la fonction reçoit `ev`, et `ev.data` dit quel plugin a changé et comment (`install`, `update`, `delete`). Elle doit être définie **avant** l'événement. → `:help nvim_create_autocmd()`, `:help vim.pack-events`
- **Compiler un plugin** : `vim.system({ 'make' }, { cwd = dossier }):wait()` lance une commande externe dans un dossier et attend qu'elle finisse. → `:help vim.system()`
- **Extensions telescope** : `require('telescope').load_extension('fzf')` branche un plugin dans telescope, ici le tri en C. `:checkhealth telescope` vérifie que tout marche. → `:help telescope.builtin`
- **Imiter un plugin** : `MiniIcons.mock_nvim_web_devicons()` fait croire à telescope et neo-tree que `nvim-web-devicons` est installé, avec les icônes de mini.icons. → `:help MiniIcons.mock_nvim_web_devicons()`
- **Raccourcis propres à une fenêtre** : `window.mappings` de neo-tree ne change les touches **que** dans l'arbre (`l` = `open`, `h` = `close_node`). → `:help neo-tree-mappings`
- **Désactiver un plugin intégré** : `vim.g.loaded_netrwPlugin = 1` fait croire à netrw qu'il est déjà chargé, donc il ne se charge pas. Doc : section *PREVENTING LOADING* de `netrw.txt`, injoignable par `:help` maintenant que netrw est désactivé.
- **Lua** : `local x = ...` crée une variable visible seulement dans le fichier (→ `:help lua-local`). On peut passer une fonction sans l'appeler : `builtin.find_files` (la fonction) et non `builtin.find_files()` (son résultat). → `:help lua-function`
- **Dossier de travail** (`:pwd`) : le point de départ de telescope et de neo-tree. project.nvim le place à la racine du projet du fichier ouvert (`.git`, `package.json`...) et retient chaque projet visité. → `:help current-directory`, `:help project.txt`
- **Notation des touches** : `<CR>` Entrée, `<Esc>` Échap, `<C-n>` Ctrl+n, `<S-Tab>` Maj+Tab. → `:help key-notation`
- **`<Cmd>...<CR>`** dans un raccourci lance une commande Ex sans passer par la ligne de commande. → `:help <Cmd>`

## Raccourcis ajoutés

| Raccourci | Action |
| --- | --- |
| `<leader>ff` | Chercher un fichier |
| `<leader>fg` | Chercher du texte dans le projet |
| `<leader>fb` | Chercher parmi les buffers ouverts |
| `<leader>fh` | Chercher dans l'aide |
| `<leader>fr` | Rouvrir la dernière recherche |
| `<leader>fo` | Rouvrir un fichier récent |
| `<leader>fk` | Chercher un raccourci (par sa description) |
| `<leader>fp` | Changer de projet (puis `<CR>` : chercher un fichier dedans, `<C-s>` : du texte) |
| `<leader>e` | Ouvrir/fermer l'arbre, sur le fichier courant |

Dans telescope : `<C-n>`/`<C-p>`, `<CR>`, `<C-x>`/`<C-v>` (splits), `<C-/>` ou `?` (aide).
Dans neo-tree : `l`/`h` ouvrir/refermer, `a` ajouter, `d` supprimer, `r` renommer, `m` déplacer, `c` copier, `H` fichiers cachés, `?` aide.

## Ce que l'essai m'a appris

J'ai d'abord essayé `mini.pick` + `mini.files`, puis je suis revenu à telescope + neo-tree : je préfère l'aperçu côte à côte et l'arbre sur le côté. Pour régler ensuite les comportements par défaut (fond gris, arbre ouvert au démarrage, navigation `h`/`l`), il a fallu lire les options par défaut du plugin (`lua/neo-tree/defaults.lua`) et les groupes de couleur du thème.
