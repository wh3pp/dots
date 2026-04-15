local servers = {
  'lua_ls',
  'tinymist',
  'cssls',
  'rust_analyzer',
  'clangd',
  'pyright',
  -- 'denols',
  'ts_ls',
  'svelte',
  'jdtls',
  'termux_language_server',
  'cmake',
  'tailwindcss',
}

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      workspace = {
        library = {
          vim.fn.expand('$VIMRUNTIME/lua'),
          '${3rd}/luv/library',
          vim.fn.stdpath('data') .. '/site/pack/deps/start/mini.nvim',
        },
      },
    },
  },
})

vim.lsp.config('tinymist', {
  filetypes = { 'typst' },
  settings = {
    formatterMode = 'typstyle',
    exportPdf = 'onType',
    semanticTokens = 'disable',
  },
})

vim.lsp.config('termux_language_server', {
  filetypes = { 'sh' },
})

vim.lsp.enable(servers)
