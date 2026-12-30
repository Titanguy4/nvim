-- Git : signes dans la marge (gitsigns), relecture des changements (codediff),
-- lazygit dans une fenêtre flottante, PR GitHub et MR GitLab (atlas).

require('gitsigns').setup({
  -- `on_attach` est appelé pour chaque buffer suivi par git : les raccourcis
  -- sont créés pour ce buffer seulement (`buffer = bufnr`), pas ailleurs.
  on_attach = function(bufnr)
    local gitsigns = require('gitsigns')
    -- `function() ... end` : une petite fonction, pour passer un argument à `nav_hunk`.
    vim.keymap.set('n', ']h', function() gitsigns.nav_hunk('next') end,
      { buffer = bufnr, desc = 'Bloc modifié suivant' })
    vim.keymap.set('n', '[h', function() gitsigns.nav_hunk('prev') end,
      { buffer = bufnr, desc = 'Bloc modifié précédent' })
    vim.keymap.set('n', '<leader>hp', gitsigns.preview_hunk,
      { buffer = bufnr, desc = "Aperçu de l'ancien code du bloc" })
    vim.keymap.set('n', '<leader>hs', gitsigns.stage_hunk,
      { buffer = bufnr, desc = 'Stage du bloc (le garder)' })
    vim.keymap.set('n', '<leader>hr', gitsigns.reset_hunk,
      { buffer = bufnr, desc = 'Annuler le bloc (revenir au dernier commit)' })
    vim.keymap.set('n', '<leader>hb', gitsigns.blame_line,
      { buffer = bufnr, desc = 'Qui a écrit cette ligne' })
  end,
})

-- codediff marche sans `setup()` : ses réglages par défaut suffisent.
-- Dans la vue, `q` la ferme (`:help codediff`).
vim.keymap.set('n', '<leader>gd', '<Cmd>CodeDiff<CR>', { desc = 'Relire les changements locaux' })

-- lazygit dans un terminal Neovim, affiché dans une fenêtre flottante.
-- Pas de plugin : `nvim_open_win` crée la fenêtre, `jobstart` y lance lazygit.
local function ouvrir_lazygit()
  -- Un buffer vide et jetable (`false` : hors de la liste des buffers, `true` : brouillon).
  local buf = vim.api.nvim_create_buf(false, true)
  -- 90 % de l'écran, centré. `vim.o.columns` et `vim.o.lines` : taille de l'écran.
  local largeur = math.floor(vim.o.columns * 0.9)
  local hauteur = math.floor(vim.o.lines * 0.9)
  vim.api.nvim_open_win(buf, true, {
    relative = 'editor',
    width = largeur,
    height = hauteur,
    col = math.floor((vim.o.columns - largeur) / 2),
    -- `+ 2` : la bordure ajoute une ligne en haut et une en bas.
    row = math.floor((vim.o.lines - vim.o.cmdheight - (hauteur + 2)) / 2),
    border = 'rounded',
  })

  -- Deux fichiers de config, le second complète le premier : le mien (thème...),
  -- puis celui du repo, qui fait ouvrir les fichiers dans ce Neovim (voir lazygit.yml).
  local dossier = vim.trim(vim.system({ 'lazygit', '--print-config-dir' }):wait().stdout)
  local configs = vim.fn.stdpath('config') .. '/lazygit.yml'
  if vim.fn.filereadable(dossier .. '/config.yml') == 1 then
    configs = dossier .. '/config.yml,' .. configs
  end

  -- `term = true` : lance lazygit dans un terminal, dans le buffer courant (le flottant).
  vim.fn.jobstart({ 'lazygit', '--use-config-file', configs }, {
    term = true,
    -- Quand lazygit se ferme, on supprime son buffer, ce qui ferme aussi la fenêtre.
    on_exit = function()
      if vim.api.nvim_buf_is_valid(buf) then
        vim.api.nvim_buf_delete(buf, { force = true })
      end
    end,
  })
  -- Mode insertion du terminal : les touches vont directement à lazygit.
  vim.cmd.startinsert()
end
vim.keymap.set('n', '<leader>gg', ouvrir_lazygit, { desc = 'Ouvrir lazygit' })

require('atlas').setup({
  ui = {
    -- Par défaut, atlas met sa propre barre de statut et force une barre unique
    -- pour tout l'écran (`laststatus=3`). `false` garde mini.statusline.
    statusline = { enable = false },
  },
  -- Déclarer un fournisseur l'active. GitHub passe par `gh`, déjà connecté.
  -- GitLab : jeton personnel lu dans la variable d'environnement GITLAB_TOKEN,
  -- jamais écrit dans le repo (voir README).
  providers = {
    github = {},
    gitlab = {
      base_url = 'https://gitlab.com',
      token = vim.env.GITLAB_TOKEN,
    },
  },
  -- Pendant la relecture d'une PR, atlas et codediff veulent les mêmes touches
  -- (`:checkhealth atlas` le signale) : `]c` (commentaire ou bloc ?) et `-`
  -- (fichier relu ou stage ?). On laisse ces touches à codediff et on déplace celles d'atlas.
  keymaps = {
    pulls = {
      review = {
        next_comment = ']C',
        prev_comment = '[C',
        toggle_file_reviewed = '<leader>v',
      },
    },
  },
})
-- atlas cherche le repo depuis le dossier du buffer actif : lancé depuis le buffer
-- « dossier » de `nvim .`, il regarde le dossier parent et ne trouve rien. Ouvrir un fichier d'abord.
-- La liste complète des PR/MR : `:Atlas pulls`.
vim.keymap.set('n', '<leader>gr', '<Cmd>Atlas review<CR>', { desc = 'Relire une PR/MR' })
