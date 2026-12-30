vim.pack.add({
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/HiPhish/rainbow-delimiters.nvim',
    'https://github.com/numToStr/Comment.nvim',
    'https://github.com/cuducos/yaml.nvim',
    'https://github.com/nvim-treesitter/nvim-treesitter-context',

})

require('nvim-treesitter').setup({
    ensure_installed = { all },
    sync_install = false,
    auto_install = true,
    highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
    },
})

require('yaml_nvim').setup({
    ft = { "yaml" }, -- optional
})

require('treesitter-context').setup()

vim.keymap.set( 'n', '<leader>tx', '<cmd>TSContext toggle<cr>', { desc = 'Toggle Treesitter Context' } )
