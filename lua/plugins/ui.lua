-- Apparence : thème, icônes, barre de statut.

-- `setup` enregistre les réglages, `colorscheme` applique le thème.
require('aether').setup({
  -- Ne pas peindre le fond : c'est celui de kitty (et sa transparence) qui se voit.
  transparent = true,
  styles = {
    sidebars = 'transparent',
    floats = 'transparent',
  },
  -- Appelée à chaque chargement du thème, donc le réglage survit à `:AetherReload`.
  -- `hl` contient les groupes de couleur, `colors` la palette d'aether.
  on_highlights = function(hl, colors)
    -- Sans fond, seule la bordure délimite une fenêtre flottante :
    -- on la passe en blanc pâle au lieu du bleu atténué par défaut.
    hl.FloatBorder = { fg = colors.light_fg, bg = colors.bg_float }

    -- Barre de statut transparente, comme le reste. On garde la couleur du texte
    -- et on retire seulement le fond. Les blocs du mode (MiniStatuslineMode*)
    -- gardent leur fond coloré : c'est lui qui montre le mode d'un coup d'œil.
    for _, group in ipairs({
      'StatusLine',             -- barre de la fenêtre active (base)
      'StatusLineNC',           -- barre des autres fenêtres
      'MiniStatuslineFilename', -- nom du fichier (la grande zone grise)
      'MiniStatuslineDevinfo',  -- Git et diagnostics
      'MiniStatuslineFileinfo', -- type de fichier, encodage, taille
      'MiniStatuslineInactive', -- barre entière d'une fenêtre inactive
    }) do
      hl[group].bg = colors.none
    end

    -- Zone de saisie de telescope : aether lui donne un fond gris et une bordure
    -- bleue. On l'aligne sur les autres flottantes : transparente, bordure blanc pâle.
    hl.TelescopePromptNormal = { bg = colors.none }
    hl.TelescopePromptBorder = { fg = colors.light_fg, bg = colors.none }
  end,
})
vim.cmd.colorscheme('aether')

-- Icônes avant la barre de statut, qui les utilise.
require('mini.icons').setup()
-- telescope et neo-tree cherchent leurs icônes dans `nvim-web-devicons`.
-- mini.icons se fait passer pour lui : un seul jeu d'icônes, un plugin de moins.
MiniIcons.mock_nvim_web_devicons()

-- Contenu de la barre : celui par défaut (exemple de `:help MiniStatusline-example-content`),
-- sauf les diagnostics. Ceux de mini.statusline sont gris comme le reste ;
-- `vim.diagnostic.status()` (natif) affiche `E:1 W:3` avec la couleur de chaque niveau.
require('mini.statusline').setup({
  content = {
    active = function()
      local mode, mode_hl = MiniStatusline.section_mode({ trunc_width = 120 })
      local git           = MiniStatusline.section_git({ trunc_width = 40 })
      local diff          = MiniStatusline.section_diff({ trunc_width = 75 })
      local lsp           = MiniStatusline.section_lsp({ trunc_width = 75 })
      local filename      = MiniStatusline.section_filename({ trunc_width = 140 })
      local fileinfo      = MiniStatusline.section_fileinfo({ trunc_width = 120 })
      local location      = MiniStatusline.section_location({ trunc_width = 75 })
      local search        = MiniStatusline.section_searchcount({ trunc_width = 75 })

      return MiniStatusline.combine_groups({
        { hl = mode_hl,                  strings = { mode } },
        { hl = 'MiniStatuslineDevinfo',  strings = { git, diff } },
        -- Une chaîne seule, hors groupe : elle garde ses propres couleurs.
        vim.diagnostic.status(),
        { hl = 'MiniStatuslineDevinfo',  strings = { lsp } },
        '%<', -- point où couper si la fenêtre est trop étroite
        { hl = 'MiniStatuslineFilename', strings = { filename } },
        '%=', -- la suite est alignée à droite
        { hl = 'MiniStatuslineFileinfo', strings = { fileinfo } },
        { hl = mode_hl,                  strings = { search, location } },
      })
    end,
  },
})
