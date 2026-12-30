vim.pack.add({
    'https://github.com/NeogitOrg/neogit',
    'https://github.com/nvim-lua/plenary.nvim',  -- required
    'https://github.com/sindrets/diffview.nvim', -- optional - Diff integration
    'https://github.com/nvim-telescope/telescope.nvim', -- optional
})

vim.keymap.set( 'n', '<Leader>go', '<cmd>Neogit kind=auto<cr>', { desc = 'Open the Neogit status buffer.' } )
vim.keymap.set( 'n', '<Leader>gf', '<cmd>Neogit cwd=%:p:h<cr>', { desc = 'Uses the repository of the current file.' } )
vim.keymap.set( 'n', '<Leader>gc', '<cmd>Neogit commit<cr>',    { desc = 'Open commit popup.' } )
