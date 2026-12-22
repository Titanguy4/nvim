-- Autocommandes : du code lancé automatiquement quand un événement se produit.

-- Un groupe pour nos autocommandes. `clear = true` vide le groupe à chaque chargement,
-- sinon recharger ce fichier créerait chaque autocommande en double.
local groupe = vim.api.nvim_create_augroup('config', { clear = true })

-- Fait clignoter le texte copié, pour voir exactement ce que `y` a pris.
vim.api.nvim_create_autocmd('TextYankPost', {
  group = groupe,
  desc = 'Surligner le texte copié',
  callback = function()
    vim.hl.on_yank({
      timeout=300
    })
  end,
})

-- Rouvre un fichier à la position où on l'avait quitté.
-- Neovim mémorise cette position dans la marque `"` (voir `:help last-position-jump`).
vim.api.nvim_create_autocmd('BufReadPost', {
  group = groupe,
  desc = 'Revenir à la dernière position du curseur',
  callback = function(args)
    -- Les messages de commit et de rebase (dans .git/) sont nouveaux à chaque fois :
    -- revenir à l'ancienne position n'aurait pas de sens.
    if args.file:find('%.git/') then
      return
    end
    local ligne = vim.api.nvim_buf_get_mark(args.buf, '"')[1]
    -- La marque peut pointer au-delà de la fin si le fichier a raccourci entre-temps.
    if ligne > 0 and ligne <= vim.api.nvim_buf_line_count(args.buf) then
      -- g`" saute à la marque sans modifier la liste des sauts (`:help g``).
      vim.cmd('normal! g`"')
    end
  end,
})
