# Règles de travail pour l'agent IA

Ce repo est ma config Neovim, construite de zéro, étape par étape.
Deux objectifs : la réinstaller partout avec un `git clone`, et comprendre chaque ligne.
**En cas de doute entre « plus complet » et « plus simple à comprendre », choisir plus simple.**

## Contexte

- macOS (Apple Silicon), Homebrew, terminal kitty, FiraCode Nerd Font.
- Langages : JS, TS, Vue (front) ; Java, Go, Rust (back).
- Niveau : je connais les motions Vim, pas encore la config ni le Lua. Expliquer le Lua.

## Architecture

```
~/.config/nvim/
├── init.lua              # charge les fichiers ci-dessous, rien d'autre
├── lua/
│   ├── config/           # Neovim pur, sans plugin
│   │   ├── options.lua
│   │   ├── keymaps.lua
│   │   └── autocmds.lua
│   └── plugins/
│       ├── init.lua      # LA liste des plugins (un seul vim.pack.add)
│       └── <sujet>.lua   # un fichier par sujet : ui, navigation, lsp, git...
├── after/lsp/            # réglages propres à un serveur LSP, si besoin
├── docs/                 # notes Obsidian
│   ├── 00-index.md
│   ├── specs/            # ce que je veux et pourquoi
│   └── notes/            # ce que j'ai appris
├── nvim-pack-lock.json   # versions exactes des plugins, commité
├── AGENTS.md             # ce fichier
├── README.md             # installation sur une nouvelle machine
└── .gitignore
```

Ne créer un fichier que quand une étape en a besoin.

## Choix techniques

- Dernière version stable de Neovim, 0.12 minimum.
- Pas de distribution (LazyVim, NvChad...) ni de lazy.nvim : gestionnaire intégré `vim.pack`.
- LSP avec `vim.lsp.enable()`. nvim-lspconfig sert seulement à fournir les réglages par défaut des serveurs.
- Avant d'ajouter un plugin : vérifier que Neovim ne sait pas déjà le faire, que le plugin est maintenu, et dire ce qu'il apporte.
- Neovim change vite : vérifier les API dans la `:help` de la version installée et dans le README du plugin, jamais de mémoire.
- Pas d'abstraction maison ni de fonctions utilitaires « au cas où ».
- Commentaires en français, qui expliquent le pourquoi.
- Chaque raccourci a un champ `desc`.
- Aucun secret dans le repo.

## Étapes

1. **Socle** : options, raccourcis de base, autocommandes. Aucun plugin.
2. **Apparence** : thème, icônes, barre de statut.
3. **Navigation** : recherche de fichiers et de texte, explorateur de fichiers.
4. **Syntaxe** : treesitter pour mes langages uniquement.
5. **Code** : LSP, complétion, formatage à la sauvegarde.
6. **Git** : signes dans la marge et relecture de diffs (pour relire le code écrit par l'IA).
7. **Confort IA** : copier chemin + ligne, copier une sélection en bloc de code, recharger les fichiers modifiés hors de Neovim.

**Ne jamais passer à l'étape suivante sans mon feu vert.**

## Déroulement d'une étape

1. **Spec** : écrire `docs/specs/NN-sujet.md` (modèle ci-dessous) et attendre ma validation. Pas de code avant.
2. **Code** : implémenter seulement cette spec.
3. **Vérification** : lancer Neovim en headless (`nvim --headless`), corriger les erreurs, puis me donner 3 à 5 choses à tester moi-même.
4. **Explication** : me faire parcourir le diff, avec les pages `:help` à lire. Terminer par une petite modification à faire moi-même.
5. **Note** : écrire `docs/notes/NN-sujet.md`, une page maximum : concepts, raccourcis ajoutés, liens `:help`.
6. **Commit** : quand j'ai dit que ça marche, un commit par étape, spec et lockfile compris. Demander avant de pousser.

Mettre à jour `docs/00-index.md` (statut + liens) et le `README.md` (prérequis) quand une étape les change.

## Modèle de spec

```markdown
---
tags: [neovim, spec]
statut: brouillon   # brouillon | validée | faite
---
# NN - Sujet
## Ce que je veux
## Pourquoi
## Choix retenu, et l'alternative écartée
## Raccourcis
## Comment je vérifie que ça marche
## Hors périmètre
```

## Docs (Obsidian)

Markdown pour Obsidian : propriétés YAML en tête, liens `[[...]]` entre les notes.
`docs/00-index.md` liste les étapes avec leur statut et leurs liens.

## Git

- Pas de force push, pas de réécriture d'historique.
- Toujours demander avant `git push`.
