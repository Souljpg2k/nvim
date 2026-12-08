return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			transparent = true,
			styles = {
				sidebars = "transparent",
				floats = "transparent",
			},
			on_highlights = function(hl, c)
				hl.LineNrBelow = { fg = c.fg_dark }
				hl.MsgArea = { fg = c.fg }
			end,
		},
		config = function(_, opts)
			require("tokyonight").setup(opts)
			vim.cmd([[colorscheme tokyonight]])
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			options = { theme = "tokyonight" },
		},
	},
	{
		"brenoprata10/nvim-highlight-colors",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			render = "background",
			enable_named_colors = true,
			enable_tailwind = true,
		},
	},
	{
		"snacks.nvim",
		opts = {
			indent = {
				enabled = true,
				char = "│",
				only_scope = false,
				only_current = false,
				hl = "SnacksIndent",
				scope = {
					enabled = true,
					char = "│",
					hl = "SnacksIndentScope",
				},
			},
			picker = {
				sources = {
					explorer = {
						focus = "list",
						layout = {
							preview = false,
							layout = {
								backdrop = false,
								width = 20,
								height = 0,
								position = "left",
								border = "none",
								box = "vertical",
								{ win = "list", border = "none" },
							},
						},
					},
				},
			},
		},
	},
}
