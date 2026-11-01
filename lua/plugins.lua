-- PLUGINS
--
-- See `:h :packadd`, `:h vim.pack`
-- See `:help vim.pack`, `:help vim.pack-examples` or the
-- excellent blog post from the creator of vim.pack and mini.nvim:
-- https://echasnovski.com/blog/2026-03-13-a-guide-to-vim-pack
--
-- Add the "nohlsearch" package to automatically disable search highlighting after
-- 'updatetime' and when going to insert mode.
vim.cmd('packadd! nohlsearch')

-- Install third-party plugins via "vim.pack.add()".
vim.pack.add({
  -- Quickstart configs for LSP
  'https://github.com/neovim/nvim-lspconfig',
  -- Autocompletion
  'https://github.com/nvim-mini/mini.completion',
  -- Enhanced quickfix/loclist
  'https://github.com/stevearc/quicker.nvim',
  -- Git integration
  'https://github.com/lewis6991/gitsigns.nvim',

  'https://github.com/folke/which-key.nvim',
  'https://github.com/nvim-mini/mini.icons',
})

require('mini.icons').setup {}
require('which-key').setup {}
require('mini.completion').setup {}
require('quicker').setup {}
require('gitsigns').setup {}




require('plugin.fzf-lua')
require('plugin.colorscheme')
