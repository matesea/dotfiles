-- Navigate with vim-tmux-navigator.
-- In a focusable floating window, skip `wincmd` and go straight to the
-- sibling tmux pane. Otherwise `wincmd` jumps to a background window.
local M = {}

local tmux_flag = { h = "L", j = "D", k = "U", l = "R" }
local nav_cmd = { h = "TmuxNavigateLeft", j = "TmuxNavigateDown", k = "TmuxNavigateUp", l = "TmuxNavigateRight" }

---@param dir "h"|"j"|"k"|"l"
function M.go(dir)
	if vim.env.TMUX and vim.fn.win_gettype() == 'popup' then
		vim.system({ "tmux", "select-pane", "-t", vim.env.TMUX_PANE, "-" .. tmux_flag[dir] })
	elseif vim.fn.exists(":" .. nav_cmd[dir]) == 2 then
		vim.cmd(nav_cmd[dir])
	else
		vim.cmd.wincmd(dir)
	end
end

---@param dir "h"|"j"|"k"|"l"
function M.fn(dir)
	return function()
		M.go(dir)
	end
end

return M
