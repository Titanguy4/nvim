-- Édition : fermeture automatique des paires et des balises.

-- `(` donne `()`, avec le curseur au milieu ; `)` devant une `)` passe par-dessus ;
-- `<BS>` entre `()` efface les deux ; `<CR>` entre `{}` ouvre une ligne au milieu.
-- Les réglages par défaut suffisent (`:help MiniPairs.config`).
require('mini.pairs').setup()

-- `<div>` ajoute `</div>` ; renommer la balise ouvrante renomme la fermante.
-- Marche dans les fichiers dont le parser treesitter est installé (html, vue, tsx).
require('nvim-ts-autotag').setup()
