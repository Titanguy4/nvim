-- Aide aux raccourcis : après une touche de début, une fenêtre liste les touches
-- suivantes avec leur `desc`. Version réduite de `:help MiniClue-examples`.
-- Chargé en dernier : mini.clue doit voir tous les raccourcis déjà créés.
local miniclue = require('mini.clue')
miniclue.setup({
  -- Les touches qui ouvrent l'aide. `mode` : 'n' = normal, 'x' = visuel.
  triggers = {
    { mode = { 'n', 'x' }, keys = '<Leader>' },
    { mode = { 'n', 'x' }, keys = 'g' },
    { mode = { 'n', 'x' }, keys = 'z' },
    { mode = 'n', keys = '[' },
    { mode = 'n', keys = ']' },
    { mode = 'n', keys = '<C-w>' },
  },
  -- Descriptions des commandes natives (`gg`, `zc`, `<C-w>v`...), qui n'ont pas de `desc`.
  clues = {
    miniclue.gen_clues.g(),
    miniclue.gen_clues.z(),
    miniclue.gen_clues.square_brackets(),
    miniclue.gen_clues.windows(),
  },
  window = {
    -- Une demi-seconde avant d'afficher la fenêtre (1 s par défaut) :
    -- si je connais le raccourci, je l'ai fini avant de la voir.
    delay = 500,
    -- Largeur calculée selon les descriptions (30 colonnes fixes par défaut, qui coupent).
    config = { width = 'auto' },
  },
})
