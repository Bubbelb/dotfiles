vim.pack.add({ 'https://github.com/mikavilpas/yazi.nvim',
        'https://github.com/nvim-lua/plenary.nvim',
})

vim.g.loaded_netrwPlugin = 1

require('yazi').setup({
    open_for_directories = false,
    keymaps = {
        show_help = "<f1>",
    },
})

vim.keymap.set( 'n', '<Leader>yy', '<cmd>Yazi toggle<cr>', { desc = 'Toggle Yazi' } )
vim.keymap.set( 'n', '<Leader>yd', '<cmd>Yazi cwd<cr>', { desc = 'Yazi in cwd' } )
vim.keymap.set( 'n', '<Leader>yf', '<cmd>Yazi<cr>', { desc = 'Yazi at current file' } )
