return {
	{
		"sindrets/diffview.nvim",
		cmd = {
			"DiffviewOpen",
			"DiffviewClose",
			"DiffviewFileHistory",
			"DiffviewFocusFiles",
			"DiffviewToggleFiles",
			"DiffviewRefresh",
			"DiffviewLog",
		},
		keys = {
			{ "<leader>gD", "<cmd>DiffviewFileHistory --follow %<cr>", desc = "Diff File" },
			{ "<leader>gD", ":DiffviewFileHistory<cr>", mode = "x", desc = "Diff Range History" },
			{ "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Diff View" },
		},
		config = function()
			local actions = require("diffview.actions")
			require("diffview").setup({
				enhanced_diff_hl = true, -- See ':h diffview-config-enhanced_diff_hl'
				view = {
					merge_tool = {
						-- ours | base | theirs on top, result below
						layout = "diff3_mixed",
					},
				},
				keymaps = {
					view = {
						{ "n", "q", actions.close },
						{ "n", "<Tab>", actions.select_next_entry },
						{ "n", "<S-Tab>", actions.select_prev_entry },
						{ "n", "<localleader>a", actions.focus_files },
						{ "n", "<localleader>e", actions.toggle_files },
					},
					file_panel = {
						{ "n", "q", actions.close },
						{ "n", "h", actions.prev_entry },
						{ "n", "o", actions.focus_entry },
						{ "n", "gf", actions.goto_file },
						{ "n", "sg", actions.goto_file_split },
						{ "n", "st", actions.goto_file_tab },
						{ "n", "<C-r>", actions.refresh_files },
						{ "n", "<localleader>e", actions.toggle_files },
					},
					file_history_panel = {
						{ "n", "q", "<cmd>DiffviewClose<CR>" },
						{ "n", "o", actions.focus_entry },
						{ "n", "O", actions.options },
					},
				},
			})
		end,
	},
}
