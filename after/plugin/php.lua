vim.api.nvim_create_autocmd("FileType", {
	pattern = "php",
	callback = function()
		vim.bo.indentexpr = ""
		vim.bo.autoindent = true
		vim.bo.smartindent = true
	end,
})
