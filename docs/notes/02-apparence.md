---
tags: [neovim, note]
étape: 02
---
# 02 - Apparence : ce que j'ai appris

Spec : [[specs/02-apparence|02-apparence]] · Index : [[00-index]]

## Concepts

- **`vim.pack`** : le gestionnaire de plugins intégré. `vim.pack.add({...})` clone les dépôts au premier lancement (après confirmation), puis les charge. Une entrée est soit une URL, soit une table `{ src = ..., version = ... }`, où `version` peut être une branche, un tag ou un commit. Les plugins sont stockés dans `~/.local/share/nvim/site/pack/core/opt/`. → `:help vim.pack`, `:help vim.pack.Spec`
- **Lockfile** : `nvim-pack-lock.json` note le commit exact de chaque plugin. Il est commité, pour que l'autre machine installe les mêmes versions. → `:help vim.pack-lockfile`
- **`setup()`** : la convention des plugins Lua. `require('plugin').setup({ options })` règle et active le plugin. Sans `setup()`, beaucoup de plugins ne font rien.
- **Groupes de couleur** (*highlight groups*) : Neovim colore des **noms** (`Comment`, `FloatBorder`, `StatusLine`…) et le thème donne une couleur à chaque nom. Pour changer une couleur, on redéfinit le groupe. `:Inspect` montre le groupe sous le curseur, et `:highlight` les liste tous. → `:help highlight-groups`, `:help :Inspect`
- **Transparence** : un groupe sans fond (`bg = 'NONE'`) laisse voir le fond de kitty. Aether le fait pour l'éditeur (`transparent = true`) ; j'ai fait pareil à la main pour la barre de statut, dans `on_highlights`.
- **`on_highlights`** : une fonction que je donne à aether, qu'il appelle à chaque chargement du thème avec ses groupes (`hl`) et sa palette (`colors`). Mes changements survivent donc à un rechargement. → README d'aether
- **Bordures** : l'option native `winborder` donne une bordure à toutes les fenêtres flottantes ; sa couleur vient du groupe `FloatBorder`. → `:help 'winborder'`, `:help hl-FloatBorder`
- **Lua** : `for _, x in ipairs(liste) do ... end` parcourt une liste ; `_` signifie « l'indice ne m'intéresse pas ». → `:help ipairs()`

## Raccourcis

Aucun raccourci ajouté. Commandes utiles :

| Commande | Action |
| --- | --- |
| `:Inspect` | Groupe de couleur sous le curseur |
| `:colorscheme` | Nom du thème actif |
| `:AetherReload` | Recharger le thème |
| `:lua vim.pack.update()` | Mettre à jour les plugins |

## Pour aller plus loin

- `:help vim.pack-examples` : exemples d'utilisation de `vim.pack`.
- `:help mini.statusline` : les sections de la barre et comment les changer.
