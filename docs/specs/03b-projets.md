---
tags: [neovim, spec]
statut: faite   # brouillon | validée | faite
---
# 03b - Projets

Index : [[00-index]] · Complète : [[specs/03-navigation|03-navigation]]

## Ce que je veux

- **Changer de projet facilement**, comme avec LazyVim : une liste de mes projets récents, je choisis, et je cherche tout de suite un fichier dedans.
- Que la recherche (`<leader>ff`, `<leader>fg`) et l'arbre (`<leader>e`) portent **toujours sur le projet du fichier ouvert**, sans `:cd` à la main.

Fichiers modifiés :

- `lua/plugins/init.lua` : un plugin en plus.
- `lua/plugins/navigation.lua` : `setup`, extension telescope, un raccourci.
- `nvim-pack-lock.json` (mis à jour automatiquement).

### Plugin (1)

| Plugin | Rôle | Maintenu ? |
| --- | --- | --- |
| [DrKJeff16/project.nvim](https://github.com/DrKJeff16/project.nvim) | Détecte la racine du projet, y place le dossier de travail, retient les projets visités, et fournit une liste dans telescope. | Oui, dernier commit décembre 2026. |

C'est la **suite maintenue** de `ahmedkhalf/project.nvim`, le plugin qu'utilise l'extra `util.project` de LazyVim. L'original n'a plus de commit depuis avril 2023.

### Comment ça marche

1. **Le dossier de travail** (`:pwd`) est le dossier à partir duquel telescope cherche et neo-tree affiche l'arbre. Aujourd'hui, c'est celui d'où j'ai lancé `nvim`.
2. **Détection automatique** : quand j'ouvre un fichier, project.nvim remonte les dossiers jusqu'à trouver un marqueur de projet (`.git`, `package.json`, `go.mod`, `Cargo.toml`, `pom.xml`...), ou demande la racine au LSP (dès l'étape 5). Il fait alors un `:cd` vers cette racine.
3. **Historique** : chaque racine détectée est notée dans un fichier JSON (dans `stdpath('data')`). Ce sont les projets proposés par `<leader>fp`.
4. **Changer de projet** : `<leader>fp` ouvre la liste dans telescope. `<CR>` sur un projet y place le dossier de travail et ouvre la recherche de fichiers dedans.

Neo-tree suit le dossier de travail par défaut : l'arbre montre donc le nouveau projet.

### Réglages (`plugins/navigation.lua`)

- Détection automatique et dossier de travail global : ce sont les valeurs par défaut.
- `require('telescope').load_extension('projects')` après celui de `fzf`.
- `require('project').setup({ telescope = { mappings = { i = { ['<C-n>'] = false } } } })`. Vérifié au code : le plugin met « renommer le projet » sur `<C-n>` dans sa liste, ce qui masque le « descendre » de telescope. `false` retire sa touche. Renommer reste possible avec `R` en mode normal.
- **Défaut connu du plugin** : tant que l'historique est vide (nouvelle machine, aucun projet visité), quitter Neovim affiche « No data available to write ». C'est sans conséquence, et ça disparaît dès qu'un premier fichier de projet est ouvert.

## Pourquoi

- Je travaille sur plusieurs projets (front Vue/TS, back Java/Go/Rust) et je passe de l'un à l'autre.
- Sans ça, il faut quitter Neovim et le relancer dans l'autre dossier, ou taper `:cd chemin` à la main. Et si j'ouvre un fichier d'un autre projet, `<leader>ff` continue de chercher dans l'ancien.

## Choix retenu, et l'alternative écartée

- **Retenu** : `project.nvim` (fork maintenu), même fonctionnement que LazyVim, avec une extension telescope incluse.
- **Mode automatique plutôt que manuel** : LazyVim active `manual_mode` (pas de `:cd` automatique). Je préfère le mode automatique, qui fait exactement ce que je veux : la recherche suit le fichier ouvert. Si un jour le `:cd` automatique me gêne (dans un monorepo, par exemple), `manual_mode = true` le coupe, et `:Project root` le fait à la demande.
- **Écarté** : `telescope-project.nvim`. On ajoute ses projets à la main dans une liste, et il n'a pas de commit depuis avril 2025.
- **Écarté** : le faire sans plugin, avec `vim.fs.root()` (natif) dans une autocommande, plus une liste de projets maison dans telescope. Ça fait plusieurs dizaines de lignes à écrire et à maintenir, ce qu'AGENTS.md demande d'éviter.
- **Écartés aussi** :
  - `neovim-project` : gère aussi les sessions, plus lourd.
  - Le sélecteur de projets de `snacks.nvim` : demanderait snacks juste pour ça.

## Raccourcis

| Raccourci | Action | Appel |
| --- | --- | --- |
| `<leader>fp` | Changer de projet (projets récents) | `:Telescope projects` |

Dans la liste des projets (raccourcis du plugin, en mode insertion) :

| Touche | Action |
| --- | --- |
| `<CR>` | Aller dans le projet et chercher un fichier |
| `<C-s>` | Chercher du texte dans le projet |
| `<C-r>` | Fichiers récents du projet |
| `<C-w>` | Changer seulement le dossier de travail |
| `<C-d>` | Retirer le projet de la liste |

Commandes utiles : `:pwd` (dossier de travail actuel), `:Project` (menu du plugin), `:checkhealth project`.

## Comment je vérifie que ça marche

1. `nvim --headless +qa` ne renvoie aucune erreur, et `:checkhealth project` est OK.
2. Je lance `nvim` depuis `~`, j'ouvre un fichier de cette config : `:pwd` affiche `~/.config/nvim`.
3. J'ouvre un fichier d'un autre projet (`:e ~/chemin/vers/projet/...`) : `:pwd` change, et `<leader>ff` cherche dans ce projet.
4. `<leader>fp` liste les deux projets. `<CR>` sur la config Neovim ouvre la recherche de fichiers dans la config.
5. `<leader>e` après un changement de projet : l'arbre montre le nouveau projet.

## Hors périmètre

- **Sessions** (rouvrir les fichiers et fenêtres de chaque projet, comme `persistence.nvim` dans LazyVim) : à voir séparément si le besoin se présente.
- Écran d'accueil avec la liste des projets.
- Navigateur de fichiers dans telescope (`telescope-file-browser`, optionnel pour le plugin) : neo-tree le remplace.
