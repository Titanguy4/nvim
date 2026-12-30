-- Point d'entrée de Neovim : il ne fait que charger les autres fichiers.
-- `require('config.options')` charge lua/config/options.lua.
-- Les options passent en premier : elles définissent la touche leader,
-- que les raccourcis utilisent.
require('config.options')
require('config.keymaps')
require('config.autocmds')
-- Les plugins : d'abord la liste (installation + chargement), puis leurs réglages.
require('plugins')
require('plugins.ui')
require('plugins.navigation')
require('plugins.syntaxe')
require('plugins.lsp')
require('plugins.edition')
require('plugins.git')
-- En dernier : l'aide aux raccourcis doit voir tous les autres raccourcis.
require('plugins.raccourcis')
