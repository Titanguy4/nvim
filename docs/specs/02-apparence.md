---
tags: [neovim, spec]
statut: faite   # brouillon | validée | faite
---
# 02 - Apparence

Index : [[00-index]] · Étape précédente : [[specs/01-socle|01-socle]]

## Ce que je veux

- Le thème **aether**, le même que sur mon autre machine.
- Un **fond transparent** : on voit le fond de kitty (et sa transparence) derrière le texte.
- Des **fenêtres flottantes bien délimitées** (aide du LSP, diagnostics, et plus tard recherche de fichiers) : une bordure arrondie, **blanc pâle**.
- Des icônes de type de fichier et une barre de statut lisible.

Ce sont **les premiers plugins** de la config, donc aussi la première utilisation de `vim.pack`.

Fichiers créés ou modifiés :

- `lua/plugins/init.lua` (nouveau) : **la** liste des plugins, un seul `vim.pack.add`.
- `lua/plugins/ui.lua` (nouveau) : réglage du thème, des icônes et de la barre de statut.
- `init.lua` : charge en plus `plugins` puis `plugins.ui`.
- `lua/config/options.lua` : deux options en plus (`winborder`, `showmode`).
- `nvim-pack-lock.json` (créé automatiquement par `vim.pack`, commité).

### Plugins (3)

| Plugin | Rôle | Maintenu ? |
| --- | --- | --- |
| [omacom/aether.nvim](https://github.com/omacom/aether.nvim), branche `v3` | Thème. Gère la transparence et colore LSP, treesitter, gitsigns et mini. | Oui, dernier commit décembre 2026. |
| [nvim-mini/mini.icons](https://github.com/nvim-mini/mini.icons) | Icônes par type de fichier. | Oui, décembre 2026. |
| [nvim-mini/mini.statusline](https://github.com/nvim-mini/mini.statusline) | Barre de statut. | Oui, décembre 2026. |

Le README d'aether demande la branche `v3`. Avec `vim.pack`, on l'écrit `version = 'v3'`, un champ qui accepte un nom de branche (voir `:help vim.pack.Spec`).

### Réglages

**Thème** (`plugins/ui.lua`) : `require('aether').setup({...})` puis `vim.cmd.colorscheme('aether')`, avec :

- `transparent = true` : aether ne peint plus le fond de l'éditeur, c'est celui de kitty qui apparaît.
- `styles.sidebars = 'transparent'` et `styles.floats = 'transparent'` : idem pour les panneaux latéraux et les fenêtres flottantes.
- `on_highlights` : on redéfinit le groupe de couleur `FloatBorder` (la bordure des flottantes) avec la couleur `light_fg` d'aether (`#c0ccd5`, un blanc pâle). Par défaut, aether utilise un bleu atténué (`border_highlight`), peu visible sur un fond transparent.

- Barre de statut transparente (ajouté après un premier essai) : dans le même `on_highlights`, on retire le fond des groupes `StatusLine*` et `MiniStatusline*`, sauf ceux du mode (`MiniStatuslineMode*`), qui gardent leur couleur pour qu'on voie le mode d'un coup d'œil.

**Côté kitty, rien à changer** : la transparence se règle déjà dans `kitty.conf` (`background_opacity`). Neovim doit juste ne pas peindre son propre fond par-dessus, et c'est le rôle de `transparent = true`.

**Options** (`config/options.lua`, du Neovim pur) :

- `winborder = 'rounded'` : bordure arrondie par défaut pour **toutes** les fenêtres flottantes (option native depuis Neovim 0.11, voir `:help 'winborder'`). Sans elle, une flottante transparente n'aurait aucun bord et se confondrait avec le code dessous.
- `showmode = false` : le mode est déjà dans la barre de statut.

**Icônes** : `require('mini.icons').setup()`, sans option.

**Barre de statut** : `require('mini.statusline').setup()`, sans option. Elle affiche le mode, la branche et le diff Git (dès l'étape 6), les diagnostics et le LSP (dès l'étape 5), le nom du fichier, le type et son icône, et la position du curseur.

## Pourquoi

- Retrouver le même environnement visuel que sur l'autre machine.
- Le fond transparent garde la cohérence avec kitty.
- Avec un fond transparent, les fenêtres flottantes n'ont plus de fond qui les distingue : seule une bordure claire permet de voir où elles commencent et finissent.
- La barre de statut par défaut affiche déjà le fichier, la position, les diagnostics et la progression LSP. Il lui manque le **mode** et la **branche Git**.
- Les icônes demandent un plugin, Neovim n'en fournit aucune.

## Choix retenu, et l'alternative écartée

- **Bordure** : retenu l'option native `winborder`. Elle s'applique partout, même aux plugins qui ne prévoient rien. Écarté : régler la bordure plugin par plugin, ce qui fait plus de code et laisse des oublis.
- **Couleur de la bordure** : retenu `on_highlights` dans le `setup` d'aether. Écarté : un `vim.api.nvim_set_hl()` après le `colorscheme`, qui serait effacé à chaque rechargement du thème (`:AetherReload`).
- **Barre de statut** : retenu `mini.statusline`, une ligne de config, qui sait lire gitsigns (étape 6). Écarté : `lualine.nvim`, plus configurable mais trop d'options, et qui demande un autre plugin d'icônes. Écarté aussi : écrire ma propre `'statusline'`, une chaîne de codes `%` difficile à lire.
- **Icônes** : retenu `mini.icons`, comme sur l'autre machine, et utilisé directement par `mini.statusline`. Écarté : `nvim-web-devicons`. Si un plugin futur l'exige, `mini.icons` peut l'imiter (`MiniIcons.mock_nvim_web_devicons()`).

## Raccourcis

Aucun nouveau raccourci. Commandes utiles à connaître :

| Commande | Action | `:help` |
| --- | --- | --- |
| `:AetherReload` | Recharger le thème après avoir modifié ses réglages | README d'aether |
| `:Inspect` | Voir quel groupe de couleur s'applique sous le curseur | `:Inspect` |
| `:lua vim.pack.update()` | Mettre à jour les plugins (voir README) | `vim.pack` |

## Comment je vérifie que ça marche

1. Premier lancement : `vim.pack` propose d'installer les 3 plugins, puis `nvim-pack-lock.json` apparaît à la racine du repo.
2. `nvim --headless +qa` ne renvoie aucune erreur.
3. J'ouvre un fichier `.lua` : les couleurs d'aether s'affichent et **le fond de kitty se voit derrière le texte**.
4. `:lua vim.diagnostic.open_float()` ou `K` sur un mot (aide) : la fenêtre flottante a une **bordure arrondie blanc pâle**.
5. Je passe en insertion : la couleur du mode change dans la barre, et `-- INSERT --` n'apparaît plus en bas.

## Hors périmètre

- Les couleurs personnalisées éventuelles de l'autre machine (table `colors`) : on part de la palette par défaut d'aether.
- La bordure du menu de complétion (`'pumborder'`) : à voir à l'étape 5, avec la complétion.
- Barre d'onglets / de buffers, écran d'accueil, notifications, animations.
- Bascule automatique clair/sombre selon macOS.
- Personnalisation des sections de la barre de statut.
