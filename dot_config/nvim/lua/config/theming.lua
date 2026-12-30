vim.pack.add({
    'https://github.com/nvim-tree/nvim-web-devicons',
    { src = 'https://codeberg.org/lifepillar/vim-solarized8', version = 'neovim' },
    'https://github.com/JManch/sunset.nvim',
})

vim.cmd.colorscheme('solarized8')

-- ==============================================================
-- Switch dark/light theme on light/day times
-- ==============================================================
require('sunset').setup({
    latitude = 52.54258,   -- north is positive, south is negative
    longitude = 4.66164,   -- east is positive, west is negative
    sunrise_offset = 1200, -- offset the sunrise by this many seconds
    sunset_offset = -1200, -- offset the sunset by this many seconds
})

