return {
	"saghen/blink.cmp",
	version = "*", -- Используйте последнюю стабильную версию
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
		-- Инициализируем LuaSnip и загружаем сниппеты из friendly-snippets
		require("luasnip").setup({})
		require("luasnip.loaders.from_vscode").lazy_load()

		-- Применяем настройки blink.cmp
		require("blink.cmp").setup(opts)
	end,
}
