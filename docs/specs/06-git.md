---
tags: [neovim, spec]
statut: faite   # brouillon | validée | faite
---
# 06 - Git

Index : [[00-index]] · Précédente : [[specs/05b-raccourcis|05b-raccourcis]]

## Ce que je veux

- Dans la marge, un signe sur chaque ligne ajoutée, modifiée ou supprimée depuis le dernier commit.
- Sauter d'un bloc modifié au suivant, voir l'ancien code, garder ou annuler ce bloc.
- Relire tous les changements du projet (fichier par fichier, avant/après côte à côte), comme dans VS Code.
- Ouvrir lazygit dans une fenêtre flottante, sans quitter Neovim.
- Relire, commenter, approuver et merger les PR GitHub et les MR GitLab depuis Neovim.

## Pourquoi

- Relire le code écrit par l'IA avant de le commiter, sans quitter Neovim.
- Garder ou jeter un changement morceau par morceau, pas tout ou rien.
- Commits, branches, push : lazygit le fait déjà bien, autant l'avoir sous la main.
- Les relectures de PR/MR dans le navigateur : pas de LSP, pas de recherche, pas mes raccourcis.

## Choix retenu, et l'alternative écartée

| Outil | Rôle |
| --- | --- |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Signes dans la marge, navigation entre blocs, aperçu, stage/annulation d'un bloc, auteur de la ligne. La référence, très active. |
| [codediff.nvim](https://github.com/esmuellert/codediff.nvim) | `:CodeDiff` : liste des fichiers modifiés + diff côte à côte façon VS Code. Pensé pour relire le travail d'une IA. |
| Terminal intégré de Neovim | lazygit dans une fenêtre flottante : quelques lignes de Lua, pas de plugin. Ouvrir un fichier depuis lazygit l'ouvre dans ce Neovim, pas dans un Neovim imbriqué. |
| [atlas.nvim](https://github.com/emrearmagan/atlas.nvim) | PR GitHub **et** MR GitLab avec un seul plugin : liste, relecture (dans codediff), commentaires, suggestions, approbation, merge. Très actif. |

- codediff télécharge au premier lancement deux petits binaires (diff et surveillance des fichiers). Ils ne sont pas dans le lockfile : notés dans le README.
- atlas est **jeune** (« breaking changes » annoncés) : je le fige sur sa dernière version publiée ; le lockfile protège des surprises.
- Connexion : GitHub passe par `gh` (déjà connecté). GitLab demande un jeton personnel, lu dans une variable d'environnement, **jamais dans le repo**.

Écarté :
- **diffview.nvim** : le plus connu, mais plus aucun commit depuis juin 2024.
- **`:DiffTool` intégré** (Neovim 0.12) : compare deux dossiers ou fichiers, mais ne connaît pas git.
- **lazygit.nvim** : un plugin juste pour ouvrir une fenêtre flottante, Neovim le fait déjà.
- **octo.nvim + gitlab.nvim** : plus mûrs, mais deux plugins, deux façons de faire ; octo est GitHub seulement, gitlab.nvim demande Go pour compiler son serveur.

## Raccourcis

| Touche | Action |
| --- | --- |
| `]h` / `[h` | Bloc modifié suivant / précédent |
| `<leader>hp` | Aperçu de l'ancien code du bloc |
| `<leader>hs` | Stage du bloc (le garder) |
| `<leader>hr` | Annuler le bloc (revenir au dernier commit) |
| `<leader>hb` | Qui a écrit cette ligne, et dans quel commit |
| `<leader>gd` | Relire tous les changements locaux (`:CodeDiff`) |
| `<leader>gg` | Ouvrir lazygit |
| `<leader>gr` | Relire une PR/MR (`:Atlas review`) |

Pendant la relecture d'une PR, atlas et codediff voulaient `]c` et `-` : ils restent à codediff (bloc suivant, stage), atlas passe à `]C` / `[C` (commentaire suivant / précédent) et `<leader>v` (fichier relu).

## Comment je vérifie que ça marche

1. `nvim --headless +qa` sans erreur.
2. Modifier une ligne : un signe apparaît ; `]h`, `<leader>hp`, `<leader>hr` fonctionnent.
3. `<leader>gd` liste les fichiers modifiés et montre l'avant/après.
4. `<leader>gg` ouvre lazygit ; `q` le ferme et je retrouve mon fichier ; `e` sur un fichier l'ouvre dans Neovim.
5. Dans un repo GitHub avec une PR ouverte, depuis un de ses fichiers : `<leader>gr` la propose et l'ouvre, je laisse un commentaire. Pareil sur un repo GitLab.

## Hors périmètre

- Issues GitHub/GitLab et Jira (atlas sait le faire : à voir plus tard).
- Créer une PR depuis Neovim (lazygit ou `gh pr create` suffisent pour l'instant).
- Résoudre des conflits de merge, historique d'un fichier.
