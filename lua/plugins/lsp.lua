-- Code : serveurs LSP (intégrés à Neovim), complétion (native) et formatage (conform).
-- `require('mason').setup()` est déjà fait dans syntaxe.lua.

-- Les outils à installer avec Mason : noms des paquets Mason (`:Mason`), qui sont
-- aussi les noms des commandes.
local outils = {
  'vtsls', 'vue-language-server', 'prettier', -- JS, TS, Vue
  'jdtls',                                    -- Java
  'gopls',                                    -- Go (Mason le compile avec `go`)
  'rust-analyzer',                            -- Rust
  'lua-language-server',                      -- Lua, pour cette config
}

-- Installe les outils manquants, en arrière-plan. Même principe que `tree-sitter-cli`
-- à l'étape 4 : seulement si la commande est introuvable, qu'elle vienne de Mason ou
-- d'ailleurs (`brew install jdtls`). Un serveur installé pendant ce lancement démarre
-- au prochain (`:restart`).
local registre = require('mason-registry')
registre.refresh(function()
  for _, nom in ipairs(outils) do
    if vim.fn.executable(nom) == 0 then
      registre.get_package(nom):install()
    end
  end
end)

-- Active les serveurs. Les noms sont ceux de nvim-lspconfig (`:help lspconfig-all`),
-- différents des noms Mason. Leurs réglages par défaut viennent du dossier `lsp/`
-- de nvim-lspconfig ; les nôtres, s'il y en a, de `after/lsp/<nom>.lua`.
vim.lsp.enable({ 'vtsls', 'vue_ls', 'jdtls', 'gopls', 'rust_analyzer', 'lua_ls' })

-- Erreurs du LSP : par défaut, un signe dans la marge et rien dans le texte.
-- Le message s'ouvre à la demande, dans une popup qui se ferme quand le curseur bouge.
vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = "Afficher l'erreur de la ligne" })

-- Panneau trouble : les erreurs groupées par fichier, mises à jour en direct.
-- `<CR>` sur une ligne y saute ; `q` ferme. Raccourcis tirés de son README.
require('trouble').setup()
vim.keymap.set('n', '<leader>xx', '<Cmd>Trouble diagnostics toggle<CR>', { desc = 'Erreurs du projet (trouble)' })
-- `filter.buf=0` : seulement le buffer courant.
vim.keymap.set('n', '<leader>xb', '<Cmd>Trouble diagnostics toggle filter.buf=0<CR>', { desc = 'Erreurs du fichier (trouble)' })

-- Complétion native : le menu s'ouvre seul pendant la frappe (`:help ins-autocompletion`),
-- activée plus bas dans les seuls buffers qui ont un serveur LSP.
-- `menuone` : menu même pour un seul choix ; `noselect` : rien n'est inséré sans `<C-y>` ;
-- `popup` : la doc du choix sélectionné dans une fenêtre à côté.
vim.o.completeopt = 'menuone,noselect,popup'

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('lsp', { clear = true }),
  desc = 'Complétion LSP et raccourcis du buffer',
  callback = function(args)
    -- Avec un serveur, les propositions viennent de lui seul : `o` = l'omnifunc, que Neovim
    -- relie au LSP. Mélangés, les mots du buffer passaient avant (`Math.ma` → `Math.Math`).
    vim.bo[args.buf].complete = 'o'
    -- Option locale au buffer : pas de menu ailleurs (recherche telescope, Markdown...).
    vim.bo[args.buf].autocomplete = true
    -- `<C-y>` applique alors aussi ce qui accompagne un choix : snippet, import ajouté...
    vim.lsp.completion.enable(true, args.data.client_id, args.buf)
    -- `buffer` : le raccourci n'existe que dans ce buffer, là où un serveur est attaché.
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = args.buf, desc = 'Aller à la définition' })
  end,
})

-- Formatage. Un formateur par type de fichier (`:set filetype?`) ; pour les autres
-- (Java, Go, Rust), `lsp_format = 'fallback'` demande au serveur LSP de formater.
local conform = require('conform')
conform.setup({
  formatters_by_ft = {
    javascript = { 'prettier' },
    javascriptreact = { 'prettier' },
    typescript = { 'prettier' },
    typescriptreact = { 'prettier' },
    vue = { 'prettier' },
    css = { 'prettier' },
    html = { 'prettier' },
    json = { 'prettier' },
    jsonc = { 'prettier' },
    yaml = { 'prettier' },
    markdown = { 'prettier' },
  },
  default_format_opts = { lsp_format = 'fallback' },
  -- Formate avant chaque `:w` ; abandonne au-delà d'une seconde pour ne pas bloquer.
  format_on_save = { timeout_ms = 1000 },
})

vim.keymap.set('n', '<leader>cf', conform.format, { desc = 'Formater le fichier' })
