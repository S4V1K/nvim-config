return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "helix", -- окно появится справа

		-- Только группы: описания отдельных клавиш теперь живут в desc
		-- самих маппингов (keys= спеков / vim.keymap.set) и подхватываются
		-- which-key автоматически — дублировать их здесь больше не нужно.
		spec = {
			{ "<leader>c", group = "Code (conform)" },
			{ "<leader>d", group = "Debug (DAP)" },
			{ "<leader>g", group = "Git (fugitive)" },
			{ "<leader>p", group = "Telescope" },
			{ "<leader>t", group = "Test (neotest)" },
			{ "<leader>x", group = "Trouble" },
			{ "<leader>ca", group = "Code (LSP)" },
		},
	},
}
