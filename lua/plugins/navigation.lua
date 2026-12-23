-- Navigation : sélecteur (telescope) et arbre de fichiers (neo-tree).

-- `local` : variable visible seulement dans ce fichier.
local telescope = require('telescope')
telescope.setup({})
-- Branche le tri en C de telescope-fzf-native à la place du tri en Lua.
telescope.load_extension('fzf')

-- `builtin` contient les sélecteurs fournis par telescope (voir `:help telescope.builtin`).
-- On passe directement la fonction, sans l'appeler : telescope la lancera à l'appui.
-- 'n' = mode normal. `f` comme « find ».
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Chercher un fichier' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Chercher du texte dans le projet' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Chercher parmi les buffers ouverts' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = "Chercher dans l'aide" })
vim.keymap.set('n', '<leader>fr', builtin.resume, { desc = 'Rouvrir la dernière recherche' })
-- Retrouve un raccourci par sa touche ou par son `desc`.
vim.keymap.set('n', '<leader>fk', builtin.keymaps, { desc = 'Chercher un raccourci' })

require('neo-tree').setup({
  -- Sans ça, `:q` sur le dernier fichier laisse neo-tree seul à l'écran.
  close_if_last_window = true,
  filesystem = {
    -- neo-tree ne s'ouvre jamais tout seul, même avec `nvim .` : seulement avec <leader>e.
    hijack_netrw_behavior = 'disabled',
  },
  window = {
    -- Naviguer comme dans le reste de Vim : `l` ouvre (dossier ou fichier),
    -- `h` referme le dossier courant (ou celui qui contient le fichier).
    mappings = {
      ['l'] = 'open',
      ['h'] = 'close_node',
    },
  },
})

-- netrw est l'explorateur intégré à Neovim, celui qui s'ouvre avec `nvim .`.
-- On le désactive : avec neo-tree, on n'en a plus besoin, et `nvim .` ouvre un buffer vide.
-- Ces variables font croire à netrw qu'il est déjà chargé, donc il ne se charge pas.
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- `toggle` ouvre ou ferme l'arbre, `reveal` le place sur le fichier courant.
-- `<Cmd>...<CR>` lance une commande Ex sans passer par la ligne de commande.
vim.keymap.set('n', '<leader>e', '<Cmd>Neotree toggle reveal<CR>', { desc = "Ouvrir/fermer l'arbre de fichiers" })
