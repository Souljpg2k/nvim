local opt = vim.opt

opt.number = true
opt.cursorline = true
opt.cursorcolumn = false
opt.relativenumber = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.autoindent = true
opt.expandtab = true
opt.smartcase = true
opt.smartindent = true
opt.smarttab = true
opt.wrap = false
opt.hlsearch = true
opt.ignorecase = true
opt.laststatus = 2
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.signcolumn = "yes"
opt.termguicolors = true
opt.fillchars:append({ eob = " " })
opt.backspace = "indent,eol,start"
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.swapfile = false
opt.backup = false
opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
opt.undofile = true
opt.autochdir = false

vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	update_in_insert = false,
})
