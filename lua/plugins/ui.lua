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
  end,
})
vim.cmd.colorscheme('aether')

-- Icônes avant la barre de statut, qui les utilise.
require('mini.icons').setup()
require('mini.statusline').setup()
