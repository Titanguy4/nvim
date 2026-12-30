-- Options de Neovim. On ne met que ce qui change le comportement par défaut.
-- `vim.g` contient les variables globales, `vim.o` les options (équivalent de `:set`).

-- Espace comme touche leader : facile à atteindre avec les deux pouces.
-- À définir avant tout raccourci qui utilise <leader>.
vim.g.mapleader = ' '

-- Numéro de la ligne courante, distances relatives ailleurs : on lit directement
-- le nombre à taper dans `5j` ou `d3k`.
vim.o.number = true
vim.o.relativenumber = true

-- Recherche insensible à la casse, sauf si le motif contient une majuscule.
vim.o.ignorecase = true
vim.o.smartcase = true

-- `y` et `p` passent par le presse-papier de macOS, comme dans les autres applications.
vim.o.clipboard = 'unnamedplus'

-- L'historique d'annulation est sauvé sur disque : `u` marche encore après réouverture.
vim.o.undofile = true

-- Marge de gauche toujours affichée : le texte ne bouge pas quand un signe y apparaît.
vim.o.signcolumn = 'yes'

-- Surligne la ligne du curseur, pour le repérer d'un coup d'œil.
vim.o.cursorline = true

-- Garde 8 lignes de contexte au-dessus et au-dessous du curseur.
vim.o.scrolloff = 8

-- Les nouvelles fenêtres s'ouvrent à droite (`:vsplit`) ou en bas (`:split`).
vim.o.splitright = true
vim.o.splitbelow = true

-- Indentation par défaut : 2 espaces. Les filetypes et le formateur peuvent imposer le leur.
vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.tabstop = 2

-- Rend visibles les tabulations et les espaces en fin de ligne (voir 'listchars').
vim.o.list = true

-- `:q` sur un fichier modifié propose d'enregistrer au lieu d'afficher une erreur.
vim.o.confirm = true

-- Bordure arrondie par défaut pour toutes les fenêtres flottantes (aide LSP,
-- diagnostics, plugins). Avec un fond transparent, c'est elle qui les délimite.
vim.o.winborder = 'rounded'

-- Le mode (NORMAL, INSERT…) est déjà affiché dans la barre de statut.
vim.o.showmode = false

-- Les fichiers s'ouvrent tout dépliés : on replie à la demande avec `zc`, `zM`...
-- (le repli par treesitter est activé dans plugins/syntaxe.lua).
vim.o.foldlevelstart = 99
-- Un bloc replié affiche sa première ligne avec ses couleurs (signature de fonction,
-- balise ouvrante, premier import), comme VS Code, au lieu du résumé « +-- 5 lignes ».
-- Le fond gris du groupe `Folded` (thème) montre que la ligne cache un bloc.
vim.o.foldtext = ''
-- Pas de points de remplissage après la ligne repliée (voir `:help 'fillchars'`).
-- `vim.opt` (et non `vim.o`) pour `:append` : ajoute à la liste sans écraser le reste.
vim.opt.fillchars:append('fold: ')
