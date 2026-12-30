-- Syntaxe : parsers treesitter (nvim-treesitter), coloration et repli (intégrés à Neovim).

-- Mason ajoute son dossier `bin` au PATH de Neovim : les outils qu'il installe
-- (tree-sitter, serveurs LSP, prettier) ne sont visibles que depuis Neovim.
require('mason').setup()

-- Un parser par langage. Les noms sont ceux de nvim-treesitter (`:help nvim-treesitter`).
local parsers = {
  'javascript', 'typescript', 'tsx', -- `tsx` pour les fichiers .tsx
  'vue', 'html', 'css',              -- un .vue contient du HTML, du JS/TS et du CSS
  'java',
  'go', 'gomod',                     -- `gomod` pour go.mod
  'rust', 'toml',                    -- `toml` pour Cargo.toml
  'json', 'yaml',
}

-- Installe les parsers manquants, en arrière-plan. Ne fait rien s'ils sont déjà là.
local function installer_parsers()
  require('nvim-treesitter').install(parsers)
end

-- nvim-treesitter compile les parsers avec la commande `tree-sitter`.
-- Si elle manque (nouvelle machine), Mason l'installe d'abord.
if vim.fn.executable('tree-sitter') == 1 then
  installer_parsers()
else
  local registre = require('mason-registry')
  -- `refresh` télécharge la liste des paquets de Mason si besoin, puis appelle la fonction.
  registre.refresh(function()
    -- `schedule_wrap` : la fin de l'installation arrive hors de la boucle principale
    -- de Neovim, où l'on n'a pas le droit d'appeler toutes ses fonctions.
    registre.get_package('tree-sitter-cli'):install({}, vim.schedule_wrap(function(ok)
      if ok then
        installer_parsers()
      end
    end))
  end)
end

-- Active treesitter dans les buffers de mes langages.
-- Ce sont des types de fichiers (`:set filetype?`), pas des noms de parsers :
-- `typescriptreact` utilise le parser `tsx`, `jsonc` (tsconfig.json) le parser `json`.
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('syntaxe', { clear = true }),
  pattern = {
    'javascript', 'javascriptreact', 'typescript', 'typescriptreact',
    'vue', 'html', 'css', 'java', 'go', 'gomod', 'rust', 'toml', 'json', 'jsonc', 'yaml',
  },
  desc = 'Activer treesitter (coloration et repli)',
  callback = function(args)
    -- Au-delà de 1 Mo (JS minifié...), treesitter ralentirait : on garde la coloration de Vim.
    if vim.fn.getfsize(vim.api.nvim_buf_get_name(args.buf)) > 1024 * 1024 then
      return
    end
    -- Le parser peut manquer (premier lancement, installation encore en cours) : on ne fait rien.
    local lang = vim.treesitter.language.get_lang(args.match)
    if not vim.treesitter.language.add(lang) then
      return
    end
    vim.treesitter.start(args.buf, lang)
    -- Repli selon l'arbre de syntaxe. `vim.wo[0][0]` : option de la fenêtre courante,
    -- pour ce buffer seulement (exemple du README de nvim-treesitter).
    vim.wo[0][0].foldmethod = 'expr'
    vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
  end,
})
