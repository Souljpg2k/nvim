return {
	{
		"neovim/nvim-lspconfig",
		config = function()
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = { diagnostics = { globals = { "vim", "hl", "Snacks" } } },
				},
			})
			vim.lsp.enable({
				"nixd",
				"clangd",
				"ts_ls",
				"html",
				"cssls",
				"emmet_language_server",
				"basedpyright",
				"ruff",
				"lua_ls",
				"gopls",
				"bashls",
				"rust_analyzer",
				"qmlls",
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		opts = {
			indent = { enable = true },
			highlight = { enable = true },
			folds = { enable = true },
			ensure_installed = {
				"bash",
				"c",
				"cpp",
				"css",
				"html",
				"javascript",
				"json",
				"lua",
				"python",
				"toml",
				"tsx",
				"typescript",
				"yaml",
				"nix",
				"go",
				"gomod",
				"gowork",
				"gosum",
				"rust",
				"vim",
				"qmljs",
			},
		},
	},
	{
		"akinsho/bufferline.nvim",
		event = "VeryLazy",
		opts = {
			options = {
				auto_toggle_bufferline = false,
			},
		},
	},
	{
		"windwp/nvim-ts-autotag",
		event = "InsertEnter",
		opts = {},
	},
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {},
	},
	{
		"saghen/blink.cmp",
		version = "1.*",
		event = "InsertEnter",
		opts = {
			keymap = { preset = "enter" },
			sources = { default = { "lsp", "path", "snippets", "buffer" } },
		},
	},
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			signs = {
				add = { text = "+" },
				delete = { text = "-" },
			},
		},
	},
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		opts = {
			formatters_by_ft = {
				c = { "clang-format" },
				cpp = { "clang-format" },
				lua = { "stylua" },
				nix = { "nixfmt" },
				html = { "prettier" },
				css = { "prettier" },
			},
			formatters = {
				prettier = {
					prepend_args = { "--tab-width", "4" },
				},
				["clang-format"] = {
					prepend_args = { "--style={BasedOnStyle: LLVM, IndentWidth: 4}" },
				},
			},
			default_format_opts = {
				lsp_format = "fallback",
			},
			format_on_save = {
				timeout_ms = 1000,
			},
		},
	},
}
