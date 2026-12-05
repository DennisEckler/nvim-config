-- mason is a package manager which helps to install lsp dap linter and formatter
-- mason-lspconfig makes the configuration easier between nvim.lspconfig and mason
vim.pack.add({
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/mason-org/mason-lspconfig.nvim',
  'https://github.com/neovim/nvim-lspconfig',
})
require('mason').setup()
require('mason-lspconfig').setup({
  automatic_enable = false,
  ensure_installed = { 'lua_ls', 'stylua' },
})

-- default lua config from :h lspconfig-all search for lua_ls
vim.lsp.config('lua_ls', {
  on_init = function(client)
    if client.workspace_folders then
      local path = client.workspace_folders[1].name
      if
        path ~= vim.fn.stdpath('config')
        and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc'))
      then
        return
      end
    end

    client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
      runtime = {
        version = 'LuaJIT',
        path = {
          'lua/?.lua',
          'lua/?/init.lua',
        },
      },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          vim.api.nvim_get_runtime_file('lua/lspconfig', false)[1],
        },
      },
    })
  end,
  settings = {
    Lua = {},
  },
})
vim.lsp.enable('lua_ls')

-- ##########################################
-- LINTER
-- ##########################################

vim.pack.add({ 'https://github.com/mfussenegger/nvim-lint' })

require('lint').linters_by_ft = {
  lua = { 'luacheck' },
}

vim.api.nvim_create_autocmd({ 'BufWritePost' }, {
  callback = function() require('lint').try_lint() end,
})

vim.diagnostic.config({
  virtual_text = {
    spacing = 4,
    prefix = '●',
  },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

-- ##########################################
-- FORMATTER
-- ##########################################

vim.pack.add({ 'https://github.com/stevearc/conform.nvim' })
require('conform').setup({
  formatters_by_ft = {
    lua = { 'stylua' },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_format = 'fallback',
  },
})

-- ##########################################
-- TREESITTER
-- ##########################################

-- treesitter helps to highlight, edit, and navigate code
vim.pack.add({ 'https://github.com/nvim-treesitter/nvim-treesitter' })
require('nvim-treesitter').setup({
  install_dir = vim.fn.stdpath('data') .. '/site',
})
require('nvim-treesitter').install({ 'lua' })
