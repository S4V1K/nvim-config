return {
	"folke/trouble.nvim",
	opts = {
		focus = true, -- забирать фокус при открытии
		win = {
			type = "split",
			position = "right", -- вертикальный сплит справа
		},
	},
	cmd = "Trouble",
	keys = {
		{
			"<leader>pd",
			"<cmd>Trouble diagnostics toggle<cr>",
			desc = "Diagnostics (Trouble)",
		},
		{
			"<leader>pD",
			"<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
			desc = "Buffer Diagnostics (Trouble)",
		},
		{
			"<leader>pS",
			"<cmd>Trouble symbols toggle<cr>", -- focus=false убран, чтобы фокус тоже забирался
			desc = "Symbols (Trouble)",
		},
		{
			"<leader>pl",
			"<cmd>Trouble lsp toggle win.position=right<cr>",
			desc = "LSP Definitions / references / ... (Trouble)",
		},
		{
			"<leader>pL",
			"<cmd>Trouble loclist toggle<cr>",
			desc = "Location List (Trouble)",
		},
		{
			"<leader>pq",
			"<cmd>Trouble qflist toggle<cr>",
			desc = "Quickfix List (Trouble)",
		},
	},
}
