vim.pack.add({
	'https://github.com/neovim/nvim-lspconfig',
	'https://github.com/nvim-mini/mini.nvim',
	'https://github.com/mbbill/undotree',
	'https://github.com/catgoose/nvim-colorizer.lua',
	'https://github.com/kevinhwang91/nvim-bqf', --better quickfix
	'https://github.com/nvim-treesitter/nvim-treesitter',
	"https://github.com/nvim-treesitter/nvim-treesitter-context",
	'https://github.com/mrcjkb/rustaceanvim',
	"https://github.com/andersevenrud/nvim_context_vt", --shows context at the end of }
	"https://github.com/MeanderingProgrammer/render-markdown.nvim",
	"https://github.com/3rd/image.nvim",
	{
		src = 'https://github.com/JavaHello/spring-boot.nvim',
		version = '218c0c26c14d99feca778e4d13f5ec3e8b1b60f0',
	},
	'https://github.com/MunifTanjim/nui.nvim',
	'https://github.com/mfussenegger/nvim-dap',
	"https://github.com/theHamsta/nvim-dap-virtual-text",
	"https://github.com/igorlfs/nvim-dap-view",
	"https://github.com/nvim-java/nvim-java",
	'https://codeberg.org/andyg/leap.nvim',
	"https://github.com/frabjous/knap", --latex renderer
	"https://github.com/lewis6991/gitsigns.nvim",
	'https://github.com/stevearc/oil.nvim',
	'https://github.com/bennypowers/nvim-regexplainer',
	"https://github.com/catppuccin/nvim",
	'https://github.com/saghen/blink.lib',
	'https://github.com/Saghen/blink.cmp',
	'https://github.com/nvimdev/lspsaga.nvim',
	"https://github.com/folke/trouble.nvim",
})
require('mini.splitjoin').setup()
-- require('mini.ai').setup()
require('mini.snippets').setup()
require('mini.surround').setup()
local miniclue = require('mini.clue')
miniclue.setup {
	triggers = {
    -- Leader triggers
    { mode = { 'n', 'x' }, keys = '<Leader>' },

    -- `[` and `]` keys
    { mode = 'n', keys = '[' },
    { mode = 'n', keys = ']' },

    -- Built-in completion
    { mode = 'i', keys = '<C-x>' },

    -- `g` key
    { mode = { 'n', 'x' }, keys = 'g' },

    -- Marks
    { mode = { 'n', 'x' }, keys = "'" },
    { mode = { 'n', 'x' }, keys = '`' },

    -- Registers
    { mode = { 'n', 'x' }, keys = '"' },
    { mode = { 'i', 'c' }, keys = '<C-r>' },

    -- Window commands
    { mode = 'n', keys = '<C-w>' },

    -- `z` key
    { mode = { 'n', 'x' }, keys = 'z' },
  },
	clues = {
    -- Enhance this by adding descriptions for <Leader> mapping groups
    miniclue.gen_clues.square_brackets(),
    miniclue.gen_clues.builtin_completion(),
    miniclue.gen_clues.g(),
    miniclue.gen_clues.marks(),
    miniclue.gen_clues.registers(),
    miniclue.gen_clues.windows(),
    miniclue.gen_clues.z(),
  },
}
require('mini.cmdline').setup()
require('mini.pick').setup()
-- require('mini.animate').setup()
require('mini.icons').setup()
require('mini.notify').setup()
require('mini.trailspace').setup()
require('mini.tabline').setup()
require('mini.statusline').setup()
require'mini.bracketed'.setup()
require('mini.extra').setup()
-- require('mini.statuscolumn').setup()

require('colorizer').setup()
require('bqf').setup()

require('nvim-treesitter').setup {
	highlight = { enable = true },
	indent = { enable = true },
	incremental_selection = {
		enable = true,
		keymaps = {
			init_selection = "<C-space>",
			node_incremental = "<C-space>",
			scope_incremental = false,
			node_decremental = "<bs>",
		},
	},
}
require('nvim_context_vt').setup()
require('image').setup()
require('java').setup()

require"gitsigns".setup {
	current_line_blame = true,
	current_line_blame_opts = {
		delay = 0
	}
}
require"regexplainer".setup()

vim.cmd.colorscheme("catppuccin-latte")
vim.api.nvim_set_hl(0, "Normal", {bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })


require"blink.cmp".build():pwait()
require"blink.cmp".setup{
	keymap = { preset = 'enter' },
	appearance = {
		nerd_font_variant = 'mono'
	},
	completion = {
		documentation = { auto_show = true }
	},
	sources = {
		default = { 'lsp', 'path', 'snippets', 'buffer' },
	},

	fuzzy = { implementation = "prefer_rust_with_warning" },
	signature = { enabled = true }
}
require"lspsaga".setup()
require"lspsaga".LightBulb = {
	enable = true
}
require"trouble".setup()
