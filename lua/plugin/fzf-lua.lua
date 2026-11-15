-- fuzzy finder for neovim
vim.pack.add({ 'https://github.com/ibhagwan/fzf-lua' })

fzf = require('fzf-lua')
fzf.setup({ fzf_colors = true })

wk = require('which-key')
wk.add({ '<leader>s', group = 'search' })

vim.keymap.set('n', '<leader>sf', function() fzf.files() end, { desc = '[Files]' })

vim.keymap.set('n', '<leader>sg', function() fzf.live_grep() end, { desc = '[Grep]' })

vim.keymap.set('n', '<leader>sb', function() fzf.buffers() end, { desc = '[Buffer]' })
