-- Réglages ajoutés à ceux de nvim-lspconfig pour vtsls (`:help lsp-config-merge`).
-- Depuis sa v3, le serveur Vue ne gère que le HTML et le CSS d'un .vue : c'est vtsls
-- qui gère le TypeScript, grâce au plugin `@vue/typescript-plugin` fourni par le
-- paquet Mason `vue-language-server` (exemple tiré de lsp/vtsls.lua de nvim-lspconfig).
local vue_plugin = {
  name = '@vue/typescript-plugin',
  location = vim.fn.stdpath('data') .. '/mason/packages/vue-language-server/node_modules/@vue/language-server',
  languages = { 'vue' },
  configNamespace = 'typescript',
}

return {
  settings = {
    vtsls = {
      tsserver = {
        globalPlugins = { vue_plugin },
      },
    },
  },
  -- Les types de fichiers par défaut, plus `vue`.
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'vue' },
}
