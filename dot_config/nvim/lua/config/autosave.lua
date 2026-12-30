vim.pack.add({ 'okuuva/auto-save.nvim' } )

require("auto-save").setup({
    enabled = false,
})

vim.keymap.set( 'n', '<leader>sa', '<cmd>ASToggle<CR>', { desc = 'Toggle auto-save' } )
