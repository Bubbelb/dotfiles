vim.pack.add({ 'https://github.com/numToStr/FTerm.nvim' })

vim.keymap.set( { 'n', 'i' }, '<C-o>', '<cmd>lua require("FTerm").toggle()<cr>', { desc = 'Toggle Terminal Window' } )
