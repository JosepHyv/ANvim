local opt = vim.opt

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

opt.hlsearch = true
opt.ruler = true
opt.termguicolors = true
opt.relativenumber = true
opt.number = true
opt.cursorline = true
opt.autoindent = true
opt.ignorecase = true
opt.title = true
opt.shell = "zsh"
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.expandtab = true
opt.wrap = true
opt.backup = false
opt.encoding = "utf-8"
opt.cmdheight = 0

-- The agent writes files behind our back; read them again.
opt.autoread = true
opt.signcolumn = "yes"
opt.scrolloff = 10

-- Reading code is the main job: folds come from Treesitter.
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99

-- oil.nvim owns the filesystem.
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

if os.getenv("TMUX") then
	opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr-o:hor20"
end
