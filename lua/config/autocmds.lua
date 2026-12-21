-- lua/config/autocmds.lua
-- Аутокомманды, не привязанные к плагинам

-- statuscolumn в списках netrw (перенесено из savik/set.lua)
vim.api.nvim_create_autocmd("FileType", {
	pattern = "netrw",
	callback = function()
		vim.wo.statuscolumn = "%l %s"
	end,
})

-- 2-пробельные отступы для скриптовых языков/конфигов
vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"javascript",
		"typescript",
		"javascriptreact",
		"typescriptreact",
		"dockerfile",
		"yaml",
	},
	callback = function()
		vim.opt_local.tabstop = 2
		vim.opt_local.softtabstop = 2
		vim.opt_local.shiftwidth = 2
		vim.opt_local.expandtab = true
	end,
})
