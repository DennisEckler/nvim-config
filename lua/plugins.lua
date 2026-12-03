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

local plugin_dir = vim.fs.joinpath(vim.fn.stdpath('config'), 'lua', 'plugin')

require('plugin.init.which-key')

for name, type in vim.fs.dir(plugin_dir) do
  if type == 'file' then
    local plugin = 'plugin.' .. name:gsub('%.lua$', '')
    require(plugin)
  end
end
--
-- local files = io.popen('ls ./plugin', 'r')
-- if files ~= nil then
--   for file in files:lines() do
--     if file ~= 'init' then
--       local plugin = 'plugin.' .. string.sub(file, 0, (string.find(file, '%.') - 1))
--       if plugin ~= nil then require(plugin) end
--     end
--   end
-- end
