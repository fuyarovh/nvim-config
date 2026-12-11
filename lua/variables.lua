vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME" .. "/.vim/undodir")
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 4
vim.opt.updatetime = 50

vim.opt.colorcolumn = "100"
vim.wo.signcolumn = "yes"

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.list = true
vim.opt.inccommand = "split"
vim.opt.hlsearch = true
vim.opt.listchars = {
	tab = '> ',
	lead = '·',
	nbsp = '␣'
}
vim.opt.termguicolors = true
