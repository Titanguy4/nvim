-- LA liste des plugins. Un seul appel à `vim.pack.add` pour toute la config.
-- Au premier lancement, `vim.pack` clone chaque dépôt (après confirmation)
-- et note la version exacte dans `nvim-pack-lock.json`.
-- Les réglages de chaque plugin sont dans les autres fichiers de ce dossier.
vim.pack.add({
  -- Thème. Son README demande la branche `v3` : `version` accepte une branche.
  { src = 'https://github.com/omacom/aether.nvim', version = 'v3' },
  -- Icônes par type de fichier, utilisées par la barre de statut.
  'https://github.com/nvim-mini/mini.icons',
  -- Barre de statut.
  'https://github.com/nvim-mini/mini.statusline',
})
