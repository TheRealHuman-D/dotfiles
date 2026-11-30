vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.guicursor = "n-v-c:block-Cursor,i-ci-ve:ver25-iCursor,v:block-vCursor,r-cr:hor20-rCursor,o:hor50"
vim.opt.numberwidth = 3
vim.opt.signcolumn = "yes:1"
vim.opt.wrap = false
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 8

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.breakindent = true

vim.opt.backup = false
vim.g.clipboard = "tmux"
vim.opt.clipboard = "unnamedplus"
vim.opt.conceallevel = 0
vim.o.fileencoding = "utf-8"

-- Scene Builder Path
vim.env.PATH = vim.env.PATH .. ":/opt/scenebuilder/bin"

-- Undo
vim.opt.undodir = os.getenv("HOME") .. "/.nvim/undodir"
vim.opt.undofile = true

vim.opt.termguicolors = true
-- Split pane
vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.colorcolumn = "100"
vim.opt.hidden = true
-- Win Border
vim.opt.winborder = "rounded"

-- Fold
vim.opt.foldcolumn = "1"
vim.opt.fillchars:append({
	eob = " ",
	fold = " ",
	foldopen = "",
	foldsep = " ",
	foldinner = " ",
	foldclose = "",
})
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

vim.opt.updatetime = 50
vim.opt.timeoutlen = 500
vim.opt.writebackup = false
vim.opt.cursorline = true

vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.inccommand = "split"

vim.opt.backspace = { "start", "eol", "indent" }
vim.opt.isfname:append("@-@")
vim.opt.shortmess:append("w")

vim.opt.mouse = "a"
vim.g.editorconfig = true
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.swapfile = false
vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"
vim.opt.autowriteall = true
