return {
	{
		"fei6409/log-highlight.nvim",
		ft = { "text", "log" },
		config = function()
			require("log-highlight").setup({
				extension = "log",
				keyword = {
					error = {
						"bug",
						"panic",
						"Panic",
						"Oops",
						"oops",
					},
					warning = {
						"retry",
						"retrying",
						"timeout",
						"Timed out",
						"timed out",
					},
					info = {
						"INFORMATION",
						"INFO",
						"info",
					},
				},
			})
			vim.opt_local.filetype = "log"
			vim.opt_local.syntax = "ON"
		end,
	},

	{ "vivien/vim-linux-coding-style",    lazy = true },

	{ "Vimjas/vim-python-pep8-indent",    lazy = true, ft = { "python" } },

	{ "octol/vim-cpp-enhanced-highlight", lazy = true, ft = { "c", "h", "S", "cpp" } },

	{ "matesea/trace32-practice.vim",     lazy = true, ft = "cmm" },

	{ "vim-scripts/scons.vim",            lazy = true, ft = "scons" },

	{ "habamax/vim-rst",                  ft = "rst" },

	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown", "norg", "rmd", "org", "codecompanion" },
		config = function()
			local rm = require("render-markdown")
			if _G.Snacks then
				Snacks.toggle({
					name = "Render Markdown",
					get = rm.get,
					set = rm.set,
				}):map("<leader>um")
			end
			vim.opt_local.wrap = true
			rm.setup({
				-- keep table rendered while the cursor is on them
				anti_conceal = {
					enabled = false,
				},
			})
		end,
	},

	{ "westeri/asl-vim", lazy = true, ft = "asl" },
}
