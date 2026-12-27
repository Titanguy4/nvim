---
tags: [neovim, spec]
statut: faite   # brouillon | validée | faite
---
# 04 - Syntaxe

Index : [[00-index]] · Précédente : [[specs/03b-projets|03b-projets]]

## Ce que je veux

- Une coloration précise (treesitter) pour JS, TS, Vue, Java, Go, Rust et leurs fichiers de config.
- Replier un bloc de code (`zc`, `zo`).
- Tout s'installe seul au premier lancement, sans rien installer hors de Neovim.
- Les mêmes versions sur toutes mes machines.
- Pas de ralentissement sur les gros fichiers (JS minifié...).

## Pourquoi

- La coloration actuelle de Vim devine avec des expressions régulières, et se trompe sur le code imbriqué (template Vue, génériques).
- Treesitter construit l'arbre de syntaxe du fichier : coloration et repli s'appuient sur la vraie structure.

## Choix retenu, et l'alternative écartée

Neovim fournit déjà le moteur treesitter, le repli et la sélection `an`/`in`. Il manque les parsers de mes langages. Deux plugins :

| Plugin | Rôle |
| --- | --- |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) (branche `main`) | Installe les parsers et leurs règles de coloration. |
| [mason.nvim](https://github.com/mason-org/mason.nvim) | Installe `tree-sitter-cli`, dont nvim-treesitter a besoin pour compiler les parsers. Servira aussi pour les serveurs LSP (étape 5). |

Parsers : `javascript`, `typescript`, `tsx`, `vue`, `html`, `css`, `java`, `go`, `gomod`, `rust`, `toml`, `json`, `yaml`. Le parser `json` sert aussi au type `jsonc` (`tsconfig.json`), à vérifier au code.

Fonctionnement :
- **Installation** : au démarrage, Mason installe `tree-sitter-cli` s'il manque, puis nvim-treesitter installe les parsers manquants. Les deux restent dans `~/.local/share/nvim/`. C'est ce que fait LazyVim.
- **Mise à jour** : après une mise à jour de nvim-treesitter, `:TSUpdate` est lancé automatiquement (autocommande `PackChanged`), comme le demande son README.
- **Versions** : `nvim-pack-lock.json` fixe la version de nvim-treesitter, qui fixe celle de chaque parser. Un `git clone` donne donc les mêmes parsers partout.
- **Repli** : un bloc replié affiche sa première ligne avec ses couleurs (signature, balise ouvrante, premier import), sur le fond gris du thème. Pas le résumé « +-- 5 lignes » de Vim.
- **Gros fichiers** : au-delà de 1 Mo, treesitter n'est pas activé ; le fichier garde la coloration de Vim.

Écartés :
- L'indentation de treesitter : expérimentale, et absente pour Vue. Le formateur de l'étape 5 réindentera à la sauvegarde.
- `brew install tree-sitter-cli` : installe l'outil sur toute la machine.
- La branche `master` de nvim-treesitter (sans CLI) : figée, prévue pour Neovim 0.11.

## Raccourcis

Aucun nouveau. Ceux qui deviennent utiles, natifs :

| Raccourci | Action |
| --- | --- |
| `an` / `in` (visuel) | Agrandir / réduire la sélection |
| `zc` / `zo` / `za` | Replier / déplier / basculer un bloc |
| `zM` / `zR` | Tout replier / tout déplier |

Commandes : `:Inspect`, `:InspectTree`, `:Mason`, `:TSUpdate`.

## Comment je vérifie que ça marche

1. `nvim --headless +qa` sans erreur ; `:checkhealth nvim-treesitter` liste mes parsers.
2. Dans un `.ts`, `:Inspect` sur un nom de fonction affiche `@function...`.
3. Dans un `.vue`, le `<script>` et le `<style>` sont colorés.
4. `v` puis `an` plusieurs fois agrandit la sélection.
5. `zc` replie une fonction ; un fichier s'ouvre toujours déplié.
6. Un fichier de plus de 1 Mo s'ouvre sans treesitter (`:Inspect` n'affiche pas de groupe `@...`).

## Hors périmètre

- `scss`, et les autres langages (une ligne à ajouter au besoin).
- `nvim-treesitter-textobjects`, `nvim-treesitter-context`.
- Le LSP (étape 5).
