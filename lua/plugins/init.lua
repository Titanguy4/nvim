-- LA liste des plugins. Un seul appel à `vim.pack.add` pour toute la config.
-- Au premier lancement, `vim.pack` clone chaque dépôt (après confirmation)
-- et note la version exacte dans `nvim-pack-lock.json`.
-- Les réglages de chaque plugin sont dans les autres fichiers de ce dossier.

-- telescope-fzf-native est écrit en C : il faut le compiler avec `make` après
-- chaque installation ou mise à jour. `vim.pack` ne le fait pas lui-même, mais
-- il émet l'événement `PackChanged` (voir `:help vim.pack-events`).
-- Défini AVANT `vim.pack.add`, sinon l'événement d'installation serait raté.
vim.api.nvim_create_autocmd('PackChanged', {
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

  -- Installe des outils dans ~/.local/share/nvim/mason (ici `tree-sitter-cli`, plus tard les serveurs LSP).
  'https://github.com/mason-org/mason.nvim',
  -- Parsers treesitter et leurs règles de coloration. Branche `main` (par défaut) :
  -- les tags `v0.x` sont ceux de l'ancienne version, figée.
  'https://github.com/nvim-treesitter/nvim-treesitter',
})
