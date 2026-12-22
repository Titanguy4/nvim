-- Raccourcis de base. Neovim en fournit déjà beaucoup (voir `:help default-mappings`),
-- on n'ajoute que ce qui manque.
-- vim.keymap.set(mode, touche, action, options) ; 'x' = mode visuel uniquement.

-- Par défaut, `<` et `>` perdent la sélection. `gv` la resélectionne,
-- ce qui permet d'indenter plusieurs fois de suite.
vim.keymap.set('x', '<', '<gv', { desc = 'Désindenter et garder la sélection' })
vim.keymap.set('x', '>', '>gv', { desc = 'Indenter et garder la sélection' })
