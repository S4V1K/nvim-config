-- lua/config/options.lua
-- Общие настройки Neovim

-- Лидеры должны быть заданы до lazy.setup(), этот файл грузится первым в init.lua
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.opt.guicursor = ""

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.wrap = false

vim.diagnostic.config({
	virtual_lines = true,
	severity_sort = true,
})

vim.opt.swapfile = false
vim.opt.backup = false
-- undo-файлы переехали из ~/vim/undodir; явный stdpath("state"),
-- чтобы не зависеть от дефолтов разных версий
vim.opt.undodir = vim.fn.stdpath("state") .. "/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50

vim.opt.colorcolumn = "80"

-- Настройки встроенного netrw (клавиша <leader>pv — в спеке netrw.lua)
vim.g.netrw_bufsettings = "noma nomod nu rnu nobl nowrap ro"
