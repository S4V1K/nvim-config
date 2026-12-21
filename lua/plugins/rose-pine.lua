-- lua/plugins/rose-pine.lua
-- Единая точка применения темы: colorscheme-вызовы из after/ убраны.
-- Если нужен Dawn — "rose-pine-dawn" в ColorMyPencils ниже.
local function ColorMyPencils(colour)
	colour = colour or "rose-pine"
	vim.cmd.colorscheme(colour)

	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

return {
	"rose-pine/neovim",
	name = "rose-pine",
	priority = 1000, -- применить раньше остальных плагинов
	config = function()
		ColorMyPencils()
	end,
}
