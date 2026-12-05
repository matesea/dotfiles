local specs = {
	{
		"sainnhe/sonokai",
		config = function()
			vim.g.sonokai_style = "default"
			vim.g.sonokai_better_performance = 1
			-- vim.g.sonokai_transparent_background = 1
			vim.g.sonokai_dim_inactive_windows = 1
		end,
	},

	{
		"projekt0n/github-nvim-theme",
		name = "github-theme",
		opts = {
			options = {
				dim_inactive = true,
				transparent = false,
				styles = {
					comments = "italic",
					keywords = "bold",
					types = "italic,bold",
				},
			},
		},
	},

	{
		"Tsuzat/NeoSolarized.nvim",
		opts = {
			style = "light",
			transparent = false,
		},
	},

	{
		"craftzdog/solarized-osaka.nvim",
		opts = {
			transparent = false,
		},
	},

	{ "ribru17/bamboo.nvim" },

	{
		"scottmckendry/cyberdream.nvim",
		opts = {
			transparent = false,
			italic_comments = true,
			hide_fillchars = false,
			borderless_telescope = true,
			terminal_colors = true,
		},
	},

	{
		"rebelot/kanagawa.nvim",
		opts = {
			compile = true,
			dimInactive = true,
		},
	},

	{ "slugbyte/lackluster.nvim" },

	{ "marko-cerovac/material.nvim" },

	{
		"marekh19/meowsoot.nvim",
		opts = {
			style = "night", -- night/dawn
			transparent = false,
		},
	},

	{
		"miikanissi/modus-themes.nvim",
		opts = {
			style = "auto", -- auto, modus_operandi, modus_vivendi
			transparent = false,
			dim_inactive = true,
		},
	},

	{ "polirritmico/monokai-nightasty.nvim" },

	{
		"loctvl842/monokai-pro.nvim",
		opts = {
			filter = "pro", -- classic | octagon | pro | machine | ristretto | spectrum
			plugins = {
				bufferline = {
					underline_selected = false,
					underline_visible = false,
				},
				indent_blankline = {
					context_highlight = "pro", -- default | pro
					context_start_underline = false,
				},
			},
		},
	},

	{ "rafi/morrow.nvim" },

	{ "rmehri01/onenord.nvim" },

	{ "nyoom-engineering/oxocarbon.nvim" },

	{
		"folke/tokyonight.nvim",
		opts = {
			style = "moon",
		},
	},
}

-- set all colorscheme's event as VeryLazy
local result = {}
for _, entry in ipairs(specs) do
	entry.event = "VeryLazy"
	table.insert(result, entry)
end
return result
