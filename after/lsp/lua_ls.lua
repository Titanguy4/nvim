-- Réglages ajoutés à ceux de nvim-lspconfig pour lua_ls, version simplifiée de
-- l'exemple de lsp/lua_ls.lua (nvim-lspconfig). Je n'écris du Lua que pour Neovim :
-- on dit au serveur que c'est du LuaJIT et où trouver l'API `vim.*`.
return {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      workspace = {
        -- Les fichiers Lua de Neovim : doc et complétion de `vim.api`, `vim.lsp`...
        library = { vim.env.VIMRUNTIME },
        -- Ne pas demander, à chaque ouverture, s'il faut configurer une bibliothèque tierce.
        checkThirdParty = false,
      },
    },
  },
}
