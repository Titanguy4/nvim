-- LA liste des plugins. Un seul appel à `vim.pack.add` pour toute la config.
-- Au premier lancement, `vim.pack` clone chaque dépôt (après confirmation)
-- et note la version exacte dans `nvim-pack-lock.json`.
-- Les réglages de chaque plugin sont dans les autres fichiers de ce dossier.

-- telescope-fzf-native est écrit en C : il faut le compiler avec `make` après
-- chaque installation ou mise à jour. `vim.pack` ne le fait pas lui-même, mais
-- il émet l'événement `PackChanged` (voir `:help vim.pack-events`).
-- Défini AVANT `vim.pack.add`, sinon l'événement d'installation serait raté.
vim.api.nvim_create_autocmd('PackChanged', {
  desc = 'Compiler fzf-native, mettre à jour les parsers treesitter',
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'telescope-fzf-native.nvim' and (kind == 'install' or kind == 'update') then
      -- `:wait()` attend la fin de la compilation : l'extension est prête dès ce lancement.
      vim.system({ 'make' }, { cwd = ev.data.path }):wait()
    end
    -- Après une mise à jour de nvim-treesitter, ses parsers doivent suivre (README du plugin).
    -- `:TSUpdate` vient du plugin : on le charge d'abord s'il ne l'est pas encore
    -- (exemple de `:help vim.pack-events`).
    if name == 'nvim-treesitter' and kind == 'update' then
      if not ev.data.active then
        vim.cmd.packadd('nvim-treesitter')
      end
      vim.cmd('TSUpdate')
    end
  end,
})

vim.pack.add({
  -- Thème. Son README demande la branche `v3` : `version` accepte une branche.
  { src = 'https://github.com/omacom/aether.nvim', version = 'v3' },
  -- Icônes par type de fichier, utilisées par la barre de statut.
  'https://github.com/nvim-mini/mini.icons',
  -- Barre de statut.
  'https://github.com/nvim-mini/mini.statusline',

  -- Bibliothèques demandées par telescope et neo-tree.
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
  -- Sélecteur. `range('*')` = dernière version publiée (tag), comme le conseille son README.
  { src = 'https://github.com/nvim-telescope/telescope.nvim', version = vim.version.range('*') },
  -- Tri des résultats de telescope en C (compilé par l'autocommande ci-dessus).
  'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
  -- Arbre de fichiers. `range('3')` = dernière version 3.x, exemple de son README.
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range('3') },
  -- Projets : détecte la racine du projet, y fait `:cd`, retient les projets visités.
  'https://github.com/DrKJeff16/project.nvim',

  -- Installe des outils dans ~/.local/share/nvim/mason : tree-sitter, serveurs LSP, prettier.
  'https://github.com/mason-org/mason.nvim',
  -- Parsers treesitter et leurs règles de coloration. Branche `main` (par défaut) :
  -- les tags `v0.x` sont ceux de l'ancienne version, figée.
  'https://github.com/nvim-treesitter/nvim-treesitter',

  -- Réglages par défaut des serveurs LSP (commande, racine du projet), un fichier
  -- par serveur dans son dossier `lsp/`. Activés avec `vim.lsp.enable()` dans lsp.lua.
  'https://github.com/neovim/nvim-lspconfig',
  -- Formatage à la sauvegarde (Prettier, ou le serveur LSP à défaut).
  { src = 'https://github.com/stevearc/conform.nvim', version = vim.version.range('*') },
  -- Ferme parenthèses, crochets, accolades et guillemets pendant la frappe.
  'https://github.com/nvim-mini/mini.pairs',
  -- Ferme et renomme les balises HTML, Vue, TSX, à l'aide des parsers treesitter.
  'https://github.com/windwp/nvim-ts-autotag',
  -- Panneau des erreurs du projet, mis à jour en direct. Branche `main` (par défaut) :
  -- la dernière version publiée (v3.7.1, 2025) plante avec Neovim 0.12 (issue #694).
  'https://github.com/folke/trouble.nvim',

  -- Fenêtre d'aide : après `<leader>`, `g`... liste les touches suivantes et leur `desc`.
  'https://github.com/nvim-mini/mini.clue',

  -- Git : signes dans la marge, navigation et actions sur les blocs modifiés.
  { src = 'https://github.com/lewis6991/gitsigns.nvim', version = vim.version.range('*') },
  -- Relecture des changements, côte à côte façon VS Code (`:CodeDiff`).
  { src = 'https://github.com/esmuellert/codediff.nvim', version = vim.version.range('*') },
  -- PR GitHub et MR GitLab. Jeune et annoncé instable : figé sur sa dernière version publiée.
  { src = 'https://github.com/emrearmagan/atlas.nvim', version = vim.version.range('*') },
})
