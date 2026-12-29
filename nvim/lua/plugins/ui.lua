return {
	{
		"rafi/theme-loader.nvim",
		version = false,
		lazy = false,
		priority = 999,
	},

	{
		"sphamba/smear-cursor.nvim",
		event = "VeryLazy",
		opts = {
			hide_target_hack = true,
			cursor_color = "none",
			delay_disable = 50,
			-- default: 0.6, range: [0, 1]
			stiffness = 0.8,
			-- default: 0.45, range: [0, 1]
			trailing_stiffness = 0.6,
			-- default: 0.5, range: [0, 1]
			stiffness_insert_mode = 0.7,
			-- default: 0.5, range: [0, 1]
			trailing_stiffness_insert_mode = 0.7,
			-- default: 0.85, range: [0, 1]
			damping = 0.95,
			-- default: 0.9, range: [0, 1]
			damping_insert_mode = 0.95,
			-- default: 0.1, range: > 0
			distance_stop_animating = 0.5,
			-- ms, for low framerate machines
			time_interval = 7,
		},
	},

	{
		"nvim-focus/focus.nvim",
		cmd = { "FocusEnable" },
		config = function()
			require("focus").setup()
			if _G.Snacks then
				Snacks.toggle({
					name = "Toggle Focus",
					get = function()
						return vim.g.focus_disable ~= true
					end,
					set = function(state)
						require("focus").focus_toggle_window()
					end,
				}):map("<leader>uf")
			end
		end,
	},

	{
		url = "https://codeberg.org/yorickpeterse/nvim-window",
		keys = {
			{
				"sp",
				function()
					require("nvim-window").pick()
				end,
				desc = "Pick Window",
			},
		},
		config = true,
	},

	{
		"rainbowhxch/accelerated-jk.nvim",
		lazy = true,
		keys = {
			{ "j", "<Plug>(accelerated_jk_gj)", desc = "Accel j" },
			{ "k", "<Plug>(accelerated_jk_gk)", desc = "Accel k" },
		},
		opts = {},
	},

	{
		"christoomey/vim-tmux-navigator",
		cond = vim.env.TMUX,
		cmd = {
			"TmuxNavigateLeft",
			"TmuxNavigateDown",
			"TmuxNavigateUp",
			"TmuxNavigateRight",
			"TmuxNavigatePrevious",
		},
		init = function()
			vim.g.tmux_navigator_no_mappings = true
		end,
		keys = {
			-- stylua: ignore start
			{ "<c-h>", function() require("config.tmux_nav").go("h") end, mode = { "n", "t" }, desc = "Go to Left Window" },
			{ "<c-j>", function() require("config.tmux_nav").go("j") end, mode = { "n", "t" }, desc = "Go to Down Window" },
			{ "<c-k>", function() require("config.tmux_nav").go("k") end, mode = { "n", "t" }, desc = "Go to Upper Window" },
			{ "<c-l>", function() require("config.tmux_nav").go("l") end, mode = { "n", "t" }, desc = "Go to Right Window" },
			-- stylua: ignore end
		},
	},

	-- floating status line
	{
		"b0o/incline.nvim",
		event = "VeryLazy",
		config = function()
			local incline = require("incline")
			local opts = {
				window = {
					margin = { vertical = 0, horizontal = 1 },
				},
				hide = {
					cursorline = "smart",
				},
				render = function(props)
					local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
					if vim.bo[props.buf].modified then
						filename = "[+] " .. filename
					end

					local icon, hl = MiniIcons.get("file", filename)
					return { { icon, group = hl }, { " " }, { filename } }
				end,
				ignore = {
					filetypes = { "gitcommit" },
				},
			}
			incline.setup(opts)
			if _G.Snacks then
				Snacks.toggle({
					name = "Toggle Incline",
					get = function()
						return require("incline").is_enabled()
					end,
					set = function()
						require("incline").toggle()
					end,
				}):map("<leader>uI")
			end
		end,
	},

	-- reposition cmdline as centered floating window
	-- XXX: manually enable
	{
		"rachartier/tiny-cmdline.nvim",
		lazy = true,
		cond = vim.fn.has("nvim-0.12"),
		config = function()
			vim.o.cmdheight = 0
			vim.opt.laststatus = 0
			vim.opt.shortmess:append("S")
			require("tiny-cmdline").setup({
				position = {
					y = "35%",
				},
				native_types = {}, -- clear '/' & '?' in native
			})
		end,
	},

	{
		"nmac427/guess-indent.nvim",
	},

	{
		"nvim-zh/colorful-winsep.nvim",
		event = { "WinLeave", "BufNewFile" },
		opts = {
			-- 'single', 'rounded', 'bold' or 'double'.
			border = "rounded",
			animate = {
				shift = {
					delay = 10, -- about 60fps
					frames = 12, -- how many frames are required to complete the animation
				},
			},
			indicator_for_2wins = {
				-- Only works when there are exactly two windows.
				position = false, -- false to disable or choose between 'center', 'start', 'end' and 'both'
				symbols = {
					-- left, down, up, right are the separator's position.
					start_left = "▸",
					end_left = "▸",
					start_down = "▴",
					end_down = "▴",
					start_up = "▾",
					end_right = "◂",
				},
			},
		},
	},
}
