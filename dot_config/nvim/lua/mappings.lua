-- A central place to store all the custom mappings
--

--- Basic
vim.keymap.set('n', '<M-,>', ':bprevious<CR>', { noremap = true, silent = true, desc = "Go to Previous Tab" })
vim.keymap.set('n', '<M-.>', ':bnext<CR>', { noremap = true, silent = true, desc = "Go to Next Tab" })
vim.keymap.set('n', '<M-/>', ':bmodified<CR>', { noremap = true, silent = true, desc = "Go to Next Modified Tab" })
vim.keymap.set('n', '<Leader>q', ':q<CR>', { noremap = true, silent = true, desc = "Quit current buffer" })
vim.keymap.set('n', '<Leader>Q', ':qa<CR>', { noremap = true, silent = true, desc = "Quit all buffers" })
vim.keymap.set('n', '<C-x>', ':x<CR>', { noremap = true, silent = true, desc = "Quit & Save current buffer" })
vim.keymap.set('n', '<C-X>', ':xa<CR>', { noremap = true, silent = true, desc = "Quit & Save all buffers" })
vim.keymap.set('n', '<Leader>sh', ':lua toggle_hlsearch()<CR>', { noremap = true, silent = true, desc = "Turn off Search highlight" })
vim.keymap.set('n', '<Leader>sn', ':lua toggle_number()<CR>', { noremap = true, silent = true, desc = "Show/Hide Line Numbers" })
vim.keymap.set('n', '<Leader>sr', ':lua toggle_relativenumber()<CR>', { noremap = true, silent = true, desc = "Show/Hide Relative Line Numbers" })

vim.keymap.set('t', '<C-t>', '<C-\\><C-n><CMD>lua require("FTerm").toggle()<CR>', { desc = "Toggle Terminal Window" })

vim.keymap.set('v', '<leader>t', "<CMD>'<,'>!column -t -s '|' -o '|'<CR>", { desc = "Make table of selection" })

-- Spell checker
vim.keymap.set('n', '<leader>sG', ':set spelllang=en_gb<cr>', { desc = 'Set Spell Checker Language to en-GB' })
vim.keymap.set('n', '<leader>sN', ':set spelllang=nl_nl<cr>', { desc = 'Set Spell Checker Language to nl-NL' })
vim.keymap.set('n', '<leader>sU', ':set spelllang=en_us<cr>', { desc = 'Set Spell Checker Language to en-US' })
vim.keymap.set('n', '<leader>sX', ':set spell!<cr>', { desc = 'Toggle Spell checker' })
vim.keymap.set('n', '<leader>sw', ':set wrap!<cr>', { desc = 'Toggle Line Wrap' })
vim.keymap.set('n', '<leader>ss', ':%s/\\s\\+$//<cr>', { desc = 'Remove all training spaces' })


-- Toggle functions (between on/off)
function toggle_number()
    vim.o.number = not vim.o.number
    vim.o.relativenumber = false
end

function toggle_relativenumber()
    vim.o.relativenumber = not vim.o.relativenumber
    vim.o.number = false
end

function toggle_hlsearch()
    vim.o.hlsearch = not vim.o.hlsearch
end

-- LSP Client mappings
vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', { noremap = true, silent = true, desc = "Keyword Help" })
vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', { noremap = true, silent = true, desc = "Go to Definition" })
vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', { noremap = true, silent = true, desc = "go to Declaration" })
vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', { noremap = true, silent = true, desc = "Go to Implementation" })
vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', { noremap = true, silent = true, desc = "Go to Type definition" })
vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', { noremap = true, silent = true, desc = "Go to Reference" })
vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', { noremap = true, silent = true, desc = "Show Function Signature Help" })
vim.keymap.set('n', 'ge', '<cmd>lua vim.lsp.diagnostic.setloclist()<cr>', { noremap = true, silent = true, desc = "Show QuickFix" })
vim.keymap.set('n', '<Leader>F', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', { noremap = true, silent = true, desc = "Reformat Buffer" })
vim.keymap.set('v', '<Leader>F', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', { noremap = true, silent = true, desc = "Reformat Visual" })
vim.keymap.set('n', '<Leader>rn', '<cmd>lua vim.lsp.buf.rename()<cr>', { noremap = true, silent = true, desc = "Rename definition" })
vim.keymap.set('x', '<Leader>a', '<cmd>lua vim.lsp.buf.code_action()<cr>', { silent = true, desc = "Select Code Action" })

