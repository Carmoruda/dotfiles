vim.cmd("let g:netrw_liststyle = 3")

local opt = vim.opt

opt.relativenumber = true
opt.number = true
opt.cursorline = true

-- tabs & indentation
opt.tabstop = 4    	    -- 4 spaces for tabs
opt.shiftwidth = 4    	-- 4 spaces for indent width
opt.expandtab = true  	-- expand tab to spaces
opt.autoindent = true 	-- copy indent from current line when starting new one

-- search settings
opt.ignorecase = true   -- ignore case when searching
opt.smartcase = true    -- if mixed case in search, assume you want case-sensitive

-- catpuccin mocha colorscheme
-- (true color terminal needed)
opt.termguicolors = true
opt.background = "dark"     -- colorschemes that can be light or dark will be made dark
opt.signcolumn = "yes"      -- show sign column so that text doesn't shift

-- backspace
opt.backspace = "indent,eol,start"  -- allow backspace on indent, end of line or instert mode start position

-- clipboard
opt.clipboard:append("unnamedplus") -- use system clipboard as default register

-- split windows
opt.splitright = true   -- split vertical window to the right
opt.splitbelow = true   -- split horizontal window to the botto

-- backspace
opt.backspace = "indent,eol,start"  -- allow backspace on indent, end of line or instert mode start position

-- clipboard
opt.clipboard:append("unnamedplus") -- use system clipboard as default register

-- split windows
opt.splitright = true   -- split vertical window to the right
opt.splitbelow = true   -- split horizontal window to the bottom
