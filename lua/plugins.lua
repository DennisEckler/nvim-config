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

require('plugin.mini')
require('plugin.which-key')
require('plugin.fzf-lua')
require('plugin.colorscheme')
require('plugin.gitsigns')
require('plugin.mason')
require('plugin.conform')
require('plugin.treesitter')
require('plugin.quicker')
require('plugin.lint')
