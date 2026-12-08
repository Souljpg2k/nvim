vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)
vim.keymap.set({ "n", "v" }, ";", ":")
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>")

vim.keymap.set("n", "<leader>e", function()
	Snacks.picker.files()
end)
vim.keymap.set("n", "<leader>t", function()
	Snacks.explorer()
end)
vim.keymap.set("n", "<leader>b", function()
	vim.o.showtabline = vim.o.showtabline == 0 and 2 or 0
end)
