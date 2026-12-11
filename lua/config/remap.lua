vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Oil)
vim.keymap.set("n", "<A-.>", '<cmd>Lspsaga code_action<CR>')
vim.keymap.set("n", "gR", function() require("trouble").open("lsp_references") end)
vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "<leader>cn", vim.cmd.cnext)
vim.keymap.set("n", "<leader>cp", vim.cmd.cprevious)

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

vim.keymap.set({'n', 'v' }, '<leader>kr', function() require("knap").process_once() end)
vim.keymap.set({'n', 'v' }, '<leader>kc', function() require("knap").close_viewer() end)
vim.keymap.set({'n', 'v' }, '<leader>ka', function() require("knap").toggle_autopreviewing() end)
vim.keymap.set({'n', 'v' }, '<leader>ksn', function() require("knap").forward_jump() end)


local map = vim.keymap.set
map('n', '<leader>ff', function()
  MiniPick.builtin.files()
end, { desc = 'Find files' })

map('n', '<leader>fg', function()
  MiniPick.builtin.files({ tool = 'git' })
end, { desc = 'Git files' })

map('n', '<leader>fs', function()
  MiniPick.builtin.grep_live()
end, { desc = 'Live grep' })

map('n', '<leader>fb', function()
  MiniPick.builtin.buffers()
end, { desc = 'Find buffers' })

vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle)

map('n', '<leader>xx', "<cmd>Trouble diagnostics toggle<cr>")
