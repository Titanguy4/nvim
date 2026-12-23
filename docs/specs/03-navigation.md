---
tags: [neovim, spec]
statut: faite   # brouillon | validée | faite
---
# 03 - Navigation

Index : [[00-index]] · Étape précédente : [[specs/02-apparence|02-apparence]]

## Ce que je veux

- **Trouver un fichier** du projet en tapant quelques lettres de son nom (recherche floue).
- **Chercher du texte** dans tout le projet, avec les résultats qui s'affichent pendant que je tape.
- Passer d'un **buffer ouvert** à un autre, et chercher dans l'**aide** de Neovim.
- Un **arbre de fichiers sur le côté**, pour voir l'arborescence et créer, renommer, déplacer ou supprimer des fichiers.

Avec les outils dont j'ai l'habitude : **telescope** et **neo-tree**.

Fichiers créés ou modifiés :

- `lua/plugins/init.lua` : 5 plugins en plus, et une autocommande qui compile `telescope-fzf-native`.
- `lua/plugins/navigation.lua` (nouveau) : réglages et raccourcis.
- `lua/plugins/ui.lua` : une ligne pour que `mini.icons` fournisse les icônes à telescope et neo-tree.
- `init.lua` : charge en plus `plugins.navigation`.
- `README.md` : prérequis `ripgrep` et outils de compilation.
- `nvim-pack-lock.json` (mis à jour automatiquement).

### Plugins (5)

| Plugin | Rôle | Version | Maintenu ? |
| --- | --- | --- | --- |
| [nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Sélecteur : fichiers, texte, buffers, aide. | dernière version taguée (`v0.2.2`), comme le conseille son README | Oui, dernier commit novembre 2026. |
| [nvim-telescope/telescope-fzf-native.nvim](https://github.com/nvim-telescope/telescope-fzf-native.nvim) | Tri des résultats en C, bien plus rapide que le tri en Lua. | branche principale | Oui. |
| [nvim-neo-tree/neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) | Arbre de fichiers latéral. | branche `3` (`vim.version.range('3')`), exemple `vim.pack` de son README | Oui, décembre 2026. |
| [nvim-lua/plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | Bibliothèque Lua, **requise** par telescope et neo-tree. | branche principale | Oui. |
| [MunifTanjim/nui.nvim](https://github.com/MunifTanjim/nui.nvim) | Composants d'interface, **requis** par neo-tree. | branche principale | Oui. |

`plenary` sert aux deux plugins, il n'est installé qu'une fois.

**Pas de `nvim-web-devicons`** : les deux README le proposent pour les icônes, mais `mini.icons` (étape 2) sait l'imiter avec `MiniIcons.mock_nvim_web_devicons()`. On garde un seul jeu d'icônes, et un plugin de moins.

### Versions : `vim.version.range()`

Pour telescope et neo-tree, on suit leur README et on se fixe sur une **version publiée** plutôt que sur la branche principale : `version = vim.version.range('*')` installe le dernier tag de version, et `vim.version.range('3')` le dernier tag `3.x`. `vim.pack.update()` passera aux versions suivantes, mais jamais à une version majeure incompatible (voir `:help vim.pack.Spec`).

### La compilation de fzf-native

Telescope trie les résultats en Lua par défaut. Son README « recommande fortement » `telescope-fzf-native`, qui fait ce tri en C : c'est ce qui le rend rapide sur un gros projet.

Ce plugin doit être **compilé** avec `make` après chaque installation ou mise à jour. `vim.pack` ne le fait pas tout seul, mais il émet l'événement `PackChanged` quand un plugin est installé ou mis à jour (voir `:help vim.pack-events`). On ajoute donc, **avant** `vim.pack.add`, une autocommande qui lance `make` dans le dossier du plugin. C'est l'exemple donné dans `:help vim.pack-events`.

`make` et `clang` viennent des outils de développement d'Apple (`xcode-select --install`), déjà présents ici. On les ajoute aux prérequis du README.

### Outil externe : ripgrep

Telescope a besoin de `rg` pour chercher du texte (`live_grep`), et l'utilise aussi pour lister les fichiers. Il est déjà installé et ignore ce qui est dans `.gitignore`. Il est déjà ajouté au README.

### Réglages (`plugins/navigation.lua`)

- **telescope** : `require('telescope').setup()` sans option, puis `require('telescope').load_extension('fzf')` pour brancher le tri en C.
- **neo-tree** : `require('neo-tree').setup({ close_if_last_window = true })`. Sans ce réglage, fermer le dernier fichier avec `:q` laisse neo-tree seul à l'écran, et il faut un deuxième `:q`.
- **neo-tree ne s'ouvre jamais tout seul** (ajouté après essai) : `filesystem.hijack_netrw_behavior = 'disabled'`, et netrw (l'explorateur intégré) est désactivé avec `vim.g.loaded_netrw = 1` et `vim.g.loaded_netrwPlugin = 1`. `nvim .` ouvre donc un buffer vide, et l'arbre n'apparaît qu'avec `<leader>e`.
- **`h`/`l` dans neo-tree** (ajouté après essai) : `l` ouvre (dossier ou fichier) et `h` referme le dossier, au lieu de `<CR>`/`C` par défaut. Réglé dans `window.mappings`. On perd le `l` par défaut (aller dans l'aperçu), mais `P` reste disponible pour l'aperçu.
- **Couleurs** (`plugins/ui.lua`, ajouté après essai) : aether donne à la zone de saisie de telescope un fond gris et une bordure bleue. Dans `on_highlights`, on rend `TelescopePromptNormal` transparent et on passe `TelescopePromptBorder` en blanc pâle, comme les autres flottantes.

## Pourquoi

- J'utilise déjà telescope et neo-tree : mes réflexes restent valables, et je peux me concentrer sur la compréhension de la config plutôt que sur un nouvel outil.
- J'ai essayé `mini.pick` et `mini.files` (voir l'alternative écartée) : l'aperçu côte à côte de telescope et l'arbre permanent de neo-tree me manquaient.
- Ouvrir un fichier par son nom et chercher du texte servent tout le temps, surtout pour relire ce que l'IA a modifié.

## Choix retenu, et l'alternative écartée

- **Retenu** : telescope + fzf-native, et neo-tree. Ce que j'y gagne : l'aperçu toujours visible à côté de la liste, l'arbre permanent sur le côté avec l'état Git (étape 6) et les diagnostics (étape 5), et les outils que je connais.
- **Le prix accepté** :
  - 5 plugins au lieu de 2.
  - Une autocommande de compilation à comprendre.
  - `make` nécessaire sur chaque machine.
- **Écarté après essai** : `mini.pick` + `mini.files`. Ils n'ont aucune dépendance et rien à compiler, mais leur aperçu remplace la liste au lieu de s'afficher à côté, et ils n'ont pas d'arbre permanent.
- **Écarté** : telescope **sans** fzf-native. On éviterait la compilation, mais le tri en Lua ralentit sur un gros projet (Java, front). On pourra le retirer facilement si la compilation pose problème.
- **Écartés aussi** :
  - `fzf-lua` : demande le binaire `fzf` et a énormément de réglages.
  - `snacks.nvim` : une collection de dizaines de modules dont on n'utiliserait qu'un.
  - `nvim-tree` : même logique que neo-tree, mais je connais déjà neo-tree.

## Raccourcis

Tous sous `<leader>` (Espace). `f` comme *find*. Ce sont ceux que propose le README de telescope.

| Raccourci | Action | Appel |
| --- | --- | --- |
| `<leader>ff` | Chercher un fichier | `builtin.find_files` |
| `<leader>fg` | Chercher du texte dans le projet (en direct) | `builtin.live_grep` |
| `<leader>fb` | Chercher parmi les buffers ouverts | `builtin.buffers` |
| `<leader>fh` | Chercher dans l'aide de Neovim | `builtin.help_tags` |
| `<leader>fr` | Rouvrir la dernière recherche | `builtin.resume` |
| `<leader>fk` | Chercher un raccourci (par touche ou par description) | `builtin.keymaps` |
| `<leader>e` | Ouvrir/fermer l'arbre, positionné sur le fichier courant | `:Neotree toggle reveal` |

Dans telescope : `<C-n>`/`<C-p>` monter/descendre, `<CR>` ouvrir, `<C-x>`/`<C-v>` ouvrir en split horizontal/vertical, `<Esc>` fermer. `<C-/>` (insertion) ou `?` (normal) liste tous les raccourcis.
Dans neo-tree : `l` ouvrir, `h` refermer, `a` ajouter (nom finissant par `/` = dossier), `d` supprimer, `r` renommer, `m` déplacer, `c` copier. `?` liste tous les raccourcis.

## Comment je vérifie que ça marche

1. Premier lancement : `vim.pack` propose d'installer les 5 plugins, `fzf-native` se compile (un fichier `build/libfzf.so` apparaît dans son dossier), et `nvim --headless +qa` ne renvoie aucune erreur.
2. `:checkhealth telescope` : `rg` trouvé, extension `fzf` chargée, pas d'erreur.
3. `<leader>ff` puis `keym` : `lua/config/keymaps.lua` apparaît **avec l'aperçu à côté**, et `<CR>` l'ouvre. `<leader>fg` puis `mapleader` trouve la ligne de `options.lua`.
4. Depuis `init.lua`, `<leader>e` : l'arbre s'ouvre à gauche avec `init.lua` surligné. `a`, `test.txt` : le fichier est créé. `d` : il est supprimé. Un deuxième `<leader>e` ferme l'arbre.
5. `nvim .` ouvre un buffer vide, sans neo-tree ni netrw. Dans l'arbre, `l` ouvre un dossier et `h` le referme. Ouvrir un fichier, puis `:q` : Neovim se ferme sans laisser neo-tree seul.

## Hors périmètre

- Afficher les fichiers cachés (`.github/`, `.env`...) dans `<leader>ff` : telescope les cache par défaut, et neo-tree aussi (`H` pour les montrer). À régler plus tard si le besoin se présente.
- Pickers LSP (symboles, références), diagnostics, Git dans telescope : étapes 5 et 6.
- Fenêtre d'aide sur les raccourcis qui s'ouvre après `<leader>` (which-key ou mini.clue) : petite étape à part après l'étape 5. En attendant, `<leader>fk` retrouve un raccourci par son `desc`.
- Personnaliser la disposition de telescope ou les sources de neo-tree (buffers, état Git).
- Extensions telescope autres que fzf, plugins optionnels de neo-tree (aperçu d'images, sélecteur de fenêtre, renommage via LSP).
