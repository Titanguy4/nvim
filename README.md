# nvim

Ma config Neovim, construite de zéro, sans distribution, avec le gestionnaire de plugins intégré `vim.pack`.
Les specs et les notes de chaque étape sont dans [`docs/`](docs/00-index.md).

## Prérequis (macOS)

```bash
brew install neovim git ripgrep
```

- Neovim **0.12 minimum** (`nvim --version`).
- Un terminal avec une [Nerd Font](https://www.nerdfonts.com/) (ici kitty + FiraCode Nerd Font) :
  `brew install --cask font-fira-code-nerd-font`.
- [ripgrep](https://github.com/BurntSushi/ripgrep) (`rg`) : recherche de fichiers et de texte (étape 3).
- Les outils de développement d'Apple (`make`, `clang`), pour compiler `telescope-fzf-native` et les parsers treesitter : `xcode-select --install`.
- Rien d'autre pour treesitter (étape 4) : au premier lancement, Mason installe `tree-sitter-cli` dans `~/.local/share/nvim/mason`, puis les parsers se compilent en arrière-plan (une à deux minutes). Il utilise `curl`, `tar`, `unzip` et `gzip`, déjà fournis par macOS.

- Pour le LSP (étape 5) : Mason installe seul les serveurs et Prettier dans `~/.local/share/nvim/mason` (`:restart` une fois l'installation finie). Il lui faut :
  - Node.js (`node`, `npm`) pour vtsls, le serveur Vue et Prettier ;
  - Java 21+ pour jdtls. Si Mason n'arrive pas à l'installer (fichier retiré du serveur d'Eclipse, voir `:Mason`), l'installer à la main (`brew install jdtls` sur macOS) : lspconfig lance le `jdtls` du PATH ;
  - Go pour gopls, Rust pour rust-analyzer : `brew install go rustup`, puis `rustup default stable`. Le `rustup` de Homebrew ne s'ajoute pas au PATH : mettre `export PATH="$(brew --prefix rustup)/bin:$PATH"` dans `~/.zshrc`.

- Pour git (étape 6) :
  - `brew install lazygit gh`, puis `gh auth login` (PR GitHub) ;
  - pour les MR GitLab : un [jeton personnel](https://gitlab.com/-/user_settings/personal_access_tokens) avec le droit `api`, dans `~/.zshrc` (**jamais dans ce repo**) : `export GITLAB_TOKEN="..."` ;
  - codediff télécharge seul deux petits binaires au premier `:CodeDiff` (`curl`, déjà fourni par macOS) ;
  - `:checkhealth atlas` dit ce qui manque.

Cette liste s'allonge à chaque étape qui a besoin d'un nouvel outil.

## Installation

```bash
# Mettre de côté une éventuelle config existante
[ -e ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.bak

git clone https://github.com/Titanguy4/nvim ~/.config/nvim
nvim
```

Au premier lancement, `vim.pack` installe tous les plugins **aux versions exactes de `nvim-pack-lock.json`**.
Si une installation échoue (réseau), relancer : `git checkout -- nvim-pack-lock.json`, puis `:restart`.

## Mettre à jour les plugins

1. Dans Neovim : `:lua vim.pack.update()`.
2. Un onglet s'ouvre avec les changements de chaque plugin. `:write` pour accepter, `:quit` pour refuser.
3. `:restart` pour charger les nouvelles versions.
4. Commiter `nvim-pack-lock.json`.

## Revenir en arrière

Si une mise à jour casse quelque chose :

```bash
git checkout HEAD -- nvim-pack-lock.json   # ou un commit plus ancien : git checkout <commit> -- nvim-pack-lock.json
```

Puis dans Neovim : `:restart`, et `:lua vim.pack.update(nil, { offline = true, target = 'lockfile' })`, puis `:write` pour confirmer.

## Synchroniser une autre machine

```bash
cd ~/.config/nvim && git pull
```

Puis dans Neovim : `:restart`, et `:lua vim.pack.update(nil, { target = 'lockfile' })`, puis `:write`.
Les plugins retirés de la config se suppriment avec `:lua vim.pack.del({ 'nom' })`.

Référence : `:help vim.pack`.
