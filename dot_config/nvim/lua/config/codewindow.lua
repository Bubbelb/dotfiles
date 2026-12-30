vim.pack.add({ 'https://github.com/starbaser/codewindow.nvim' })

vim.keymap.set( 'n', "<Leader>mo", "<cmd>lua require('codewindow').open_minimap()<cr>", { desc = "Open MiniMap" } )
vim.keymap.set( 'n', "<Leader>mc", "<cmd>lua require('codewindow').close_minimap()<cr>", { desc = "Close MiniMap" } )
vim.keymap.set( 'n', "<Leader>mf", "<cmd>lua require('codewindow').toggle_focus()<cr>", { desc = "(Un-)Focus MiniMap" } )
vim.keymap.set( 'n', "<Leader>mm", "<cmd>lua require('codewindow').toggle_minimap()<cr>", { desc = "Toggle MiniMap" } )

require('codewindow').setup()
