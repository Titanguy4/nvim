---
tags: [neovim, spec]
statut: faite   # brouillon | validée | faite
---
# 01 - Socle

Index : [[00-index]]

## Ce que je veux

Un Neovim agréable **sans aucun plugin** : des options, quelques raccourcis et deux autocommandes. C'est la base sur laquelle viendront les autres étapes.

Fichiers créés :

- `init.lua` : charge les 3 fichiers ci-dessous, rien d'autre.
- `lua/config/options.lua`
- `lua/config/keymaps.lua`
- `lua/config/autocmds.lua`

### Options (`options.lua`)

Je ne mets **que ce qui change le comportement par défaut** de Neovim 0.12. J'ai vérifié chaque valeur avec `nvim --clean`.

| Option | Valeur | Ce que ça fait |
| --- | --- | --- |
| `mapleader` | espace | La touche « préfixe » de mes raccourcis. À définir avant tout raccourci. |
| `number` + `relativenumber` | oui | Numéro de la ligne courante, distances relatives ailleurs (pratique pour `5j`, `d3k`). |
| `ignorecase` + `smartcase` | oui | Recherche insensible à la casse, sauf si je tape une majuscule. |
| `clipboard` | `unnamedplus` | `y` et `p` passent par le presse-papier de macOS. |
| `undofile` | oui | L'historique d'annulation survit à la fermeture du fichier. |
| `signcolumn` | `yes` | La marge de gauche est toujours là, donc le texte ne bouge pas quand Git ou le LSP y affichent un signe. |
| `cursorline` | oui | Surligne la ligne du curseur. |
| `scrolloff` | 8 | Garde 8 lignes visibles au-dessus et au-dessous du curseur. |
| `splitright` + `splitbelow` | oui | Les nouvelles fenêtres s'ouvrent à droite ou en bas, comme on s'y attend. |
| `expandtab`, `shiftwidth=2`, `tabstop=2` | | Indentation par défaut : 2 espaces. Les filetypes (Go, Rust…) et le formateur de l'étape 5 imposeront leur propre style. |
| `list` | oui | Affiche les tabulations et les espaces en fin de ligne (utile pour relire du code généré). |
| `confirm` | oui | `:q` sur un fichier modifié me demande quoi faire au lieu d'afficher une erreur. |

### Raccourcis (`keymaps.lua`)

Très peu, car Neovim en a déjà beaucoup (voir la section *Raccourcis*).

### Autocommandes (`autocmds.lua`)

1. **Surligner le texte copié** pendant un instant (`TextYankPost` + `vim.hl.on_yank()`), pour voir ce que `y` a pris.
2. **Rouvrir un fichier là où je l'avais laissé** (`BufReadPost` + la marque `"`). Neovim ne le fait pas par défaut. C'est la recette de `:help last-position-jump`.

Les deux autocommandes sont regroupées dans un `augroup` avec `clear = true`, pour qu'elles ne soient pas créées en double si je recharge le fichier.

## Pourquoi

- Comprendre ce que fait Neovim **sans** plugin avant d'en ajouter, pour savoir ensuite ce que chaque plugin apporte vraiment.
- Les options ci-dessus corrigent les défauts qui gênent le plus au quotidien (numéros de ligne, presse-papier, recherche, annulation).

## Choix retenu, et l'alternative écartée

- **Presse-papier** : retenu `unnamedplus`, qui est simple et fait ce qu'on attend venant d'un autre éditeur. Écarté : garder les registres séparés et utiliser `"+y`. C'est plus « Vim », mais pénible au début, et l'étape 7 (copier un chemin ou du code pour l'IA) a besoin du presse-papier système.
- **Effacer le surlignage de recherche** : retenu le raccourci **déjà présent** `Ctrl-L` (il fait `:nohlsearch`). Écarté : remapper `<Esc>`, qui ferait doublon.
- **Navigation entre fenêtres** : retenu les raccourcis natifs `Ctrl-w h/j/k/l`. Écarté : remapper `Ctrl-h/j/k/l`, car ça écraserait `Ctrl-L` (ci-dessus) et ça ajoute du code pour un gain minime.
- **Un seul gros `init.lua`** : écarté. L'architecture découpée par sujet est imposée dès le départ, pour que chaque fichier reste court.

## Raccourcis

Ajoutés par moi (chacun avec un `desc`) :

| Mode | Touche | Action |
| --- | --- | --- |
| Visuel | `<` / `>` | Désindente/indente **et garde la sélection** (pour pouvoir répéter). |

Déjà fournis par Neovim 0.12, à connaître (aucun code) :

| Touche | Action | `:help` |
| --- | --- | --- |
| `Ctrl-L` | Efface le surlignage de recherche | `CTRL-L-default` |
| `Ctrl-w h/j/k/l` | Change de fenêtre | `CTRL-W` |
| `gcc` / `gc` (visuel) | Commente / décommente | `commenting` |
| `[d` / `]d` | Diagnostic précédent / suivant (utile à l'étape 5) | `default-mappings` |
| `Y` | Copie jusqu'à la fin de la ligne | `default-mappings` |

## Comment je vérifie que ça marche

1. `nvim --headless +qa` ne renvoie aucune erreur.
2. J'ouvre un fichier : je vois les numéros relatifs, la ligne du curseur et une marge à gauche.
3. Je tape `yy` : la ligne clignote, et `Cmd-V` la colle dans une autre application.
4. Je cherche `/foo` puis `/Foo` : la première recherche ignore la casse, la seconde non.
5. Je modifie un fichier, je le ferme, je le rouvre : le curseur revient à sa place et `u` annule encore mes changements.

## Hors périmètre

- Tout plugin, thème ou barre de statut (étape 2).
- Les raccourcis LSP et le diagnostic (étape 5).
- Le rechargement des fichiers modifiés hors de Neovim (étape 7).
- La suppression automatique des espaces en fin de ligne (ce sera le rôle du formateur, étape 5).
