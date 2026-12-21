return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		-- Список парсеров — источник истины при восстановлении на чистой машине.
		-- (main-ветка плагина: установка программная, :TSInstall тоже доступен)
		local parsers = {
			"bash", "blade", "c", "cpp", "css", "dockerfile", "html",
			"javascript", "json", "lua", "markdown", "php", "php_only",
			"python", "tsx", "typescript", "yaml",
		}
		vim.schedule(function()
			local ts = require("nvim-treesitter")
			local installed = ts.get_installed()
			local missing = {}
			for _, p in ipairs(parsers) do
				if not vim.tbl_contains(installed, p) then
					missing[#missing + 1] = p
				end
			end
			if #missing > 0 then
				ts.install(missing, { with_sync = false })
			end
		end)

		-- Нативный старт (без модуля configs) — бывш. after/plugin/treesitter.lua
		vim.api.nvim_create_autocmd("FileType", {
			callback = function()
				local lang = vim.treesitter.language.get_lang(vim.bo.filetype)
				if lang and vim.treesitter.language.add(lang) then
					vim.treesitter.start()
				end
			end,
		})
	end,
}
