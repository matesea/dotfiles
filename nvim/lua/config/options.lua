-- Neovim builtin in filetype plugins settings.
vim.g.no_gitrebase_maps = 1 -- See $VIMRUNTIME/ftplugin/gitrebase.vim
vim.g.no_man_maps = 1       -- See $VIMRUNTIME/ftplugin/man.vim
for _, plugin in pairs({
	"netrw",
	"netrwPlugin",
	"netrwSettings",
	"netrwFileHandlers",
	"gzip",
	"zip",
	"zipPlugin",
	"tar",
	"tarPlugin",
	"getscript",
	"getscriptPlugin",
	"vimball",
	"vimballPlugin",
	"2html_plugin",
	"logipat",
	"rrhelper",
	"spellfile_plugin",
	"matchit",
	"matchparen",
	"node_provider",
	"ruby_provider",
	"perl_provider",
	"python3_provider",
}) do
	vim.g["loaded_" .. plugin] = 1
end

vim.g.mapleader = " "
vim.g.maplocalleader = ";"
vim.g.have_nerd_font = true
vim.opt.laststatus = 3 -- global statusline
vim.opt.showmode = false
vim.opt.number = true
vim.opt.relativenumber = false
-- set as 'a' to allow mouse scroll
vim.opt.mouse = ""

vim.opt.breakindent = true

-- iwhite: ignore changes in amount of white space
vim.opt.diffopt:append({
	"iwhite",
	"indent-heuristic",
	"algorithm:patience",
	"context:999999",
})

-- less window redraw to speed up
vim.opt.lazyredraw = true

-- set how many lines of history vim has to remember
vim.opt.history = 2000

-- omni completion, smart autocompletion for programs
-- when invoked, the text before the cursor is inspected to guess what might follow
-- A popup menu offers word completion choices that may include struct and class members, system functions
vim.opt.ofu = "syntaxcomplete#Completion"

vim.opt.hidden = true
vim.opt.whichwrap:append("<,>,h,l")
vim.opt.magic = true
vim.opt.ignorecase = true
vim.opt.shiftround = true
vim.opt.shiftwidth = 2
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.hlsearch = true

vim.opt.errorbells = false
vim.opt.visualbell = false

vim.opt.timeout = true
vim.opt.ttimeout = true
vim.opt.timeoutlen = 300 -- Time out on mappings
vim.opt.ttimeoutlen = 10 -- Time out on key codes
vim.opt.updatetime = 250 -- idle time to write swap and trigger CursorHold

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitkeep = "screen"
vim.opt.splitbelow = true

-- Skip clipboard over SSH, so the OSC 52 integration works.
if vim.env.SSH_TTY then
	vim.g.clipboard = 'osc52'
end

vim.opt.pumblend = 10 -- Popup blend
vim.opt.pumheight = 10 -- Maximum number of entries in a popup

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-guide-options`
vim.o.list = true
vim.opt.listchars = {
	tab = '  ',
	extends = '⟫',
	precedes = '⟪',
	conceal = '',
	nbsp = '␣',
	trail = '·',
}

vim.opt.showbreak = '⤷  ' -- ↪	⤷

-- Preview substitutions live, as you type!
vim.o.inccommand = "split"

if vim.fn.has("nvim-0.11") == 1 then
	vim.opt.tabclose:append({ "uselast" })
end

vim.opt.encoding = "utf8"
vim.cmd([[
    try
        lang en_US
    catch
    endtry
    ]])
vim.opt.fileformats = { "unix", "dos", "mac" }
-- vim.opt.t_vb = ''

vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false

-- setup undo
vim.opt.undofile = true
vim.opt.undolevels = 10000

vim.opt.expandtab = false
vim.opt.tabstop = 2
vim.opt.scrolloff = 999
vim.opt.sidescrolloff = 8 -- Columns of context
vim.opt.signcolumn = "yes"
vim.opt.linebreak = true
vim.opt.textwidth = 500

vim.opt.wrap = false
vim.opt.winwidth = 30 -- Minimum width for active window
vim.opt.winheight = 1 -- Minimum height for active window
vim.opt.winminheight = 1 -- Minimum height for inactive window
vim.opt.winborder = "rounded"

vim.opt.switchbuf = "usetab"
vim.opt.showtabline = 1

if vim.fn.has('nvim-0.13') == 1 then
	vim.opt.shortmess:append('u')
end

-- set fold
vim.opt.foldmethod = "indent"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldnestmax = 15
-- vim.wo.foldcolumn = '1'
vim.opt.fillchars = {
	foldopen = '', --  󰅀▾
	foldclose = '', --  󰅂▸
	fold = ' ', -- ⸱
	foldsep = ' ',
	foldinner = ' ',
	diff = '╱',
	eob = ' ',
	horiz = '━',
	horizup = '┻',
	horizdown = '┳',
	vert = '┃',
	vertleft = '┫',
	vertright = '┣',
	verthoriz = '╋',
}


vim.opt.cursorline = true
vim.opt.virtualedit = "block"

vim.opt.smoothscroll = true
vim.opt.spelllang = { 'en' }

-- setup grep parameters and format
if vim.fn.executable("rg") == 1 then
	vim.opt.grepprg = "rg -S --vimgrep --no-heading --no-column"
	vim.opt.grepformat = "%f:%l:%c:%m,%f:%l:%m"
else
	vim.opt.grepprg = "grep -nH"
end

-- setup terminal colors
vim.cmd("set t_Co=256")
vim.opt.termguicolors = true

vim.g.markdown_recommended_style = 0
vim.g.no_markdown_maps = 1

--[[
  ShDa (viminfo for vim): session data history
  --------------------------------------------
  ! - Save and restore global variables (their names should be without lowercase letter).
  ' - Specify the maximum number of marked files remembered. It also saves the jump list and the change list.
  < - Maximum of lines saved for each register. All the lines are saved if this is not included, <0 to disable pessistent registers.
  % - Save and restore the buffer list. You can specify the maximum number of buffer stored with a number.
  / or : - Number of search patterns and entries from the command-line history saved. vim.o.history is used if it’s not specified.
  f - Store file (uppercase) marks, use 'f0' to disable.
  s - Specify the maximum size of an item’s content in KiB (kilobyte).
      For the viminfo file, it only applies to register.
      For the shada file, it applies to all items except for the buffer list and header.
  h - Disable the effect of 'hlsearch' when loading the shada file.

  :oldfiles - all files with a mark in the shada file
  :rshada   - read the shada file (:rviminfo for vim)
  :wshada   - write the shada file (:wrviminfo for vim)
]]
vim.o.shada = [[!,'10000,<0,s100,h]]

-- global variable with source code filetype
FiletypeCode = { "c", "h", "S", "cpp", "python", "vim", "sh", "lua", "java" }
FiletypeLSP = { "python", "vim", "lua" }

if vim.fn.has("nvim-0.12") == 1 then
	-- tiny-cmdline
	require("vim._core.ui2").enable({})
end

-- automatically clear hlsearch
vim.on_key(function(char)
	if vim.fn.mode() == "n" then
		local new_hlsearch = vim.tbl_contains({ "<CR>", "n", "N", "*", "#", "?", "/" }, vim.fn.keytrans(char))
		if vim.opt.hlsearch:get() ~= new_hlsearch then
			vim.opt.hlsearch = new_hlsearch
		end
	end
end, vim.api.nvim_create_namespace("auto_hlsearch"))

-- restore cursor to file position in previous editing session
vim.api.nvim_create_autocmd("BufReadPost", {
	callback = function(args)
		local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
		local line_count = vim.api.nvim_buf_line_count(args.buf)
		if mark[1] > 0 and mark[1] <= line_count then
			vim.api.nvim_buf_call(args.buf, function()
				vim.cmd('normal! g`"zz')
			end)
		end
	end,
})

-- enable cindent for c/cpp filetype
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "c", "cpp" },
	callback = function()
		vim.opt_local.cindent = true
	end,
})
