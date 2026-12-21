return {
	"saghen/blink.cmp",
	-- ВАЖНО: не "*": blink v2 требует отдельный saghen/blink.lib из
	-- pkg-менеджера и ломает свежий бут. v1.* работает сам; миграция
	-- на v2 — отдельное осознанное решение.
	version = "v1.*",
	lazy = false, -- Плагин должен быть готов к работе при входе в режим вставки
	dependencies = {
		"L3MON4D3/LuaSnip",
		"rafamadriz/friendly-snippets", -- Коллекция готовых сниппетов
	},
	opts = {
		-- Включаем пресет для LuaSnip
		snippets = { preset = "luasnip" },

		-- Настройка клавиш (пример, близкий к nvim-cmp)
		keymap = {
			preset = "default",
			["<C-p>"] = { "select_prev", "fallback" },
			["<C-n>"] = { "select_next", "fallback" },
			["<C-y>"] = { "accept", "fallback" },
			["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
			["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
			["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
		},

		-- Источники автодополнения
		sources = {
			default = { "lsp", "path", "snippets", "buffer" },
		},

		-- Включаем отображение сигнатур функций
		signature = { enabled = true },
	},
	config = function(_, opts)
		-- LuaSnip уже инициализирован в lua/plugins/LuaSnip.lua
		require("blink.cmp").setup(opts)
	end,
}
