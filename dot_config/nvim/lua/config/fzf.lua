vim.pack.add({
    'https://github.com/ibhagwan/fzf-lua',
    'https://github.com/nvim-tree/nvim-web-devicons',
})

vim.keymap.set( 'n', '<leader>ff', '<CMD>lua require("fzf-lua").files()<cr>', { desc = 'Start File Picker (fzf)' })
vim.keymap.set( 'n', '<leader>fF', '<CMD>lua require("fzf-lua").files({ resume = true } )<cr>', { desc = 'Resume File Picker (fzf)' })
vim.keymap.set( 'n', '<leader>fR', '<CMD>lua require("fzf-lua").resume()<cr>', { desc = 'Resume last query (fzf)' })
vim.keymap.set( 'n', '<leader>fw', '<CMD>lua require("fzf-lua").global()<cr>', { desc = 'Start Global Picker (fzf)' })
vim.keymap.set( 'n', '<leader>fh', '<CMD>lua require("fzf-lua").history()<cr>', { desc = 'Open History/Buffers (fzf)' })
vim.keymap.set( 'n', '<leader>fq', '<CMD>lua require("fzf-lua").quickfix()<cr>', { desc = 'Open QuickFix (fzf)' })
vim.keymap.set( 'n', '<leader>fQ', '<CMD>lua require("fzf-lua").quickfix_stack()<cr>', { desc = 'Open QuickFix Stack (fzf)' })
vim.keymap.set( 'n', '<leader>fl', '<CMD>lua require("fzf-lua").loclist()<cr>', { desc = 'Open Location List (fzf)' })
vim.keymap.set( 'n', '<leader>fL', '<CMD>lua require("fzf-lua").loclist_stack()<cr>', { desc = 'Open Location List Stack (fzf)' })
vim.keymap.set( 'n', '<leader>ft', '<CMD>lua require("fzf-lua").treesitter()<cr>', { desc = 'Show Treesitter Symbols (fzf)' })

vim.keymap.set( 'n', '<leader>fgg', '<CMD>lua require("fzf-lua").grep()<cr>', { desc = 'Start grep (fzf)' })
vim.keymap.set( 'n', '<leader>fgG', '<CMD>lua require("fzf-lua").grep_last()<cr>', { desc = 'Restart last grep (fzf)' })
vim.keymap.set( 'v', '<leader>fgv', '<CMD>lua require("fzf-lua").grep_visual()<cr>', { desc = 'Start grep from visual (fzf)' })
vim.keymap.set( 'v', '<leader>fgq', '<CMD>lua require("fzf-lua").grep_quickfix()<cr>', { desc = 'Start grep on quickfix list (fzf)' })
vim.keymap.set( 'v', '<leader>fgl', '<CMD>lua require("fzf-lua").grep_location()<cr>', { desc = 'Start grep from location list (fzf)' })

