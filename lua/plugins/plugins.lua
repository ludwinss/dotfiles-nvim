return {
	-- LANGUAGES
	{
		"williamboman/mason.nvim",
		lazy = false,
		build = ":MasonUpdate",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		lazy = false,
		dependencies = { "williamboman/mason.nvim" },
		config = function()
			require("plugins.languages.mason-lsp").setup()
		end,
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		lazy = false,
		dependencies = { "williamboman/mason.nvim" },
		config = function()
			require("plugins.languages.mason-tools")
		end,
	},
	{
		"rmagatti/auto-session",
		config = function()
			require("plugins.languages.sessions")
		end,
	},
	{
		"stevearc/conform.nvim",
		config = function()
			require("plugins.languages.conform-nvim")
		end,
	},
	{
		"mfussenegger/nvim-lint",
		config = function()
			require("plugins.languages.linter")
		end,
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
		},
		config = function()
			require("plugins.languages.lsp-config")
		end,
		lazy = false,
	},
	{
		"folke/lazydev.nvim",
		ft = "lua",
		dependencies = { "Bilal2453/luvit-meta" },
	},
	{
		"hrsh7th/nvim-cmp",
		lazy = false,
		config = function()
			require("plugins.languages.completitions")
		end,
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-cmdline",
			"saadparwaiz1/cmp_luasnip",
			{
				"L3MON4D3/LuaSnip",
				dependencies = { "rafamadriz/friendly-snippets" },
				build = "make install_jsregexp",
			},
		},
	},
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		dependencies = {
			{
				"nvim-treesitter/nvim-treesitter-textobjects",
				branch = "main",
			},
		},
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("plugins.languages.treesitter")
		end,
	},
	-- UI
	{
		"stevearc/oil.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("plugins.ui.oil-ui")
		end,
		lazy = false,
	},
	{
		"glepnir/dashboard-nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("plugins.ui.dashboard")
		end,
		lazy = false,
		priority = 999,
	},
	{
		"stevearc/quicker.nvim",
		event = { "VeryLazy" },
		config = function()
			require("plugins.ui.quicker-ui")
		end,
	},
	{
		"folke/zen-mode.nvim",
		config = function()
			require("plugins.ui.zenmode")
		end,
	},
	{
		"folke/todo-comments.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope.nvim",
		},
		config = function()
			require("plugins.ui.todo")
		end,
		event = "VeryLazy",
	},
	{
		"nvim-tree/nvim-web-devicons",
		config = function()
			require("plugins.ui.nvim-web-devicons")
		end,
	},
	{
		"NvChad/nvim-colorizer.lua",
		lazy = true,
		config = function()
			require("plugins.ui.colorizer")
		end,
	},
	{
		"folke/noice.nvim",
		dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
		event = "VeryLazy",
		config = function()
			require("plugins.ui.noice")
		end,
	},
	{ "nvim-telescope/telescope-ui-select.nvim" },
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-lua/popup.nvim",
			"tpope/vim-fugitive",
			"isak102/telescope-git-file-history.nvim",
		},
		cmd = "Telescope",
		config = function()
			require("plugins.ui.telescope")
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		event = "VeryLazy",
		config = function()
			require("plugins.ui.lualine-nvim")
		end,
	},
	{
		"folke/which-key.nvim",
		event = { "VeryLazy" },
		config = function()
			require("plugins.ui.which-key")
		end,
	},
	{
		"lewis6991/gitsigns.nvim",
		event = "VeryLazy",
		config = function()
			require("plugins.ui.gitsigns")
		end,
	},
	{
		"f-person/git-blame.nvim",
		cmd = { "GitBlameToggle" },
		config = function()
			require("plugins.ui.git-blame")
		end,
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		event = { "VeryLazy" },
		config = function()
			require("plugins.ui.indent-blankline")
		end,
	},
	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewClose", "DiffviewOpen" },
		config = function()
			require("plugins.ui.diffview")
		end,
	},
	{
		"kylechui/nvim-surround",
		event = "VeryLazy",
		config = function()
			require("nvim-surround").setup({})
		end,
	},
	-- THEMES
	{
		"AlexvZyl/nordic.nvim",
		priority = 1000,
		config = function()
			require("plugins.themes.nordic")
		end,
		lazy = false,
	},
	{
		"folke/tokyonight.nvim",
		lazy = true,
		priority = 1000,
		config = function()
			require("plugins.themes.tokyonight")
		end,
	},
	{
		"sainnhe/gruvbox-material",
		lazy = true,
		priority = 1000,
		config = function()
			require("plugins.themes.gruvbox-material")
		end,
	},
	{
		"ellisonleao/gruvbox.nvim",
		priority = 1000,
		config = function()
			require("plugins.themes.gruvbox-config")
		end,
	},
	{
		"kvrohit/rasmus.nvim",
		priority = 1000,
		config = function()
			require("plugins.themes.rasmus")
		end,
	},
	{
		"alligator/accent.vim",
		priority = 1000,
		config = function()
			require("plugins.themes.accent")
		end,
	},
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			{
				"rcarriga/nvim-dap-ui",
				dependencies = { "nvim-neotest/nvim-nio" },
				config = function()
					require("plugins.ui.dapui-nvim")
				end,
			},
		},
		event = "VeryLazy",
		config = function()
			require("plugins.languages.dap.init")
		end,
	},
	{
		"aserowy/tmux.nvim",
		event = "VeryLazy",
		config = function()
			require("tmux").setup({
				copy_sync = {
					enable = true,
					-- El proveedor de clipboard usa stdin y soporta yanks grandes.
					-- La sincronización de registros usa `printf` y supera ARG_MAX
					-- al copiar archivos extensos, como los JSON de traducciones.
					sync_clipboard = true,
					sync_registers = false,
					sync_registers_keymap_put = false,
					sync_registers_keymap_reg = false,
					sync_deletes = false,
					sync_unnamed = false,
				},
			})
		end,
	},
	{
		"vyfor/cord.nvim",
		build = "./build || .\\build",
		event = "VeryLazy",
	},
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = {
			label = {
				uppercase = false,
				style = "overlay",
			},
			highlight = {
				backdrop = true,
			},
		},
	},
	{
		"kawre/leetcode.nvim",
		build = ":TSUpdate html",
		dependencies = {
			"nvim-telescope/telescope.nvim",
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-treesitter/nvim-treesitter",
			"rcarriga/nvim-notify",
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			require("plugins.languages.leetcode-config")
		end,
	},
	{
		"akinsho/toggleterm.nvim",
		lazy = false,
		config = function()
			require("plugins.ui.toggleterm-nvim")
		end,
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		opts = {},
	},
	{
		"nvim-neotest/neotest",
		event = "VeryLazy",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
			"antoinemadec/FixCursorHold.nvim",

			"nvim-neotest/neotest-go",
			"nvim-neotest/neotest-python",
			"nvim-neotest/neotest-jest",
			"rouge8/neotest-rust",
		},
		config = function()
			require("plugins.languages.neotest")
		end,
	},
	{
		"stevearc/overseer.nvim",
		opts = {},
	},
	{
		"NeogitOrg/neogit",
		lazy = true,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"sindrets/diffview.nvim",

			"nvim-telescope/telescope.nvim",
			"ibhagwan/fzf-lua",
			"nvim-mini/mini.pick",
			"folke/snacks.nvim",
		},
		cmd = "Neogit",
	},
	{
		"nvimdev/lspsaga.nvim",
		config = function()
			require("lspsaga").setup({})
		end,
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
		{
			"nvim-flutter/flutter-tools.nvim",
			lazy = false,
			dependencies = {
				"nvim-lua/plenary.nvim",
				"stevearc/dressing.nvim",
			},
			config = function()
				require("plugins.languages.flutter-tools-nvim")
			end,
		},
		{
			"rhart92/codex.nvim",
		},
	},
	{
		"coder/claudecode.nvim",
		dependencies = { "folke/snacks.nvim" },
		config = true,
	},
}
