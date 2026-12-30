---
tags: [neovim, note]
---
# 06 - Git

Index : [[00-index]] · Spec : [[specs/06-git|06-git]] · Précédente : [[notes/05b-raccourcis|05b-raccourcis]]

## Concepts

- **Bloc (hunk)** : un groupe de lignes modifiées d'un seul tenant. gitsigns compare le buffer au dernier commit, bloc par bloc.
- **Raccourcis locaux à un buffer** : `on_attach` de gitsigns reçoit `bufnr` ; `{ buffer = bufnr }` limite le raccourci à ce buffer. `]h` n'existe que dans les fichiers suivis par git.
- **Fonction anonyme** : `function() gitsigns.nav_hunk('next') end` emballe un appel avec argument. Sans argument, on passe la fonction directement (`gitsigns.preview_hunk`, sans `()`).
- **Terminal intégré** : `nvim_open_win` ouvre une fenêtre flottante, `jobstart(cmd, { term = true })` y lance un programme. `on_exit` est appelé quand il se ferme.
- **`$NVIM`** : dans un terminal de Neovim, cette variable donne l'adresse du Neovim parent. Le preset lazygit `nvim-remote` s'en sert pour ouvrir un fichier dans le parent (nouvel onglet) plutôt que dans un Neovim imbriqué.
- **Plusieurs configs lazygit** : `--use-config-file a,b` charge `a` puis `b` par-dessus.
- **atlas trouve le repo** par le dossier du **buffer actif**, puis `:pwd`. Depuis le buffer « dossier » de `nvim .`, il regarde le parent : pas de repo. Ouvrir un fichier d'abord.
- **Conflits de touches entre plugins** : `:checkhealth atlas` les signale ; on déplace celles d'un des deux.

## Piège connu

project.nvim (étape 3b) fait un `:cd` sur chaque nouveau buffer vide (`:tabnew`) : il part du dossier de lancement de `nvim`, et `~/Laboratory` (qui a un `.github`) est pris pour un projet. Son réglage censé ignorer les buffers vides est retiré par sa propre vérification de config. Contourné : `<leader>gp` supprimé, vues atlas par défaut.

## Raccourcis

| Touche | Action |
| --- | --- |
| `]h` / `[h` | Bloc modifié suivant / précédent |
| `<leader>hp` / `hs` / `hr` / `hb` | Aperçu, stage, annuler le bloc ; auteur de la ligne |
| `<leader>gd` | Relire les changements locaux (codediff ; `q` ferme, `gf` ouvre le fichier) |
| `<leader>gg` | lazygit (`e` ouvre un fichier dans un onglet, `q` ferme) |
| `<leader>gr` | Relire une PR/MR (atlas) |

Dans une relecture atlas : `c` commentaire en attente, `C` envoyé tout de suite, `dd` supprimer, `e` modifier, `]C` / `[C` commentaire suivant, `<leader>v` fichier relu, `]u` fichier non relu, `<leader>b` liste des fichiers, `gE` modifier la PR (puis `gE` : commit + push), `<leader>gs` envoyer la relecture, `g?` toutes les touches.

## Aide

`:help gitsigns.nav_hunk()` · `:help gitsigns-config-on_attach` · `:help codediff` · `:help atlas-commands` · `:help atlas-keymaps` · `:help nvim_open_win()` · `:help jobstart()` · `:help terminal` · `:help vim.system()`
