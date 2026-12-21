return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		-- optional but recommended
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	},
	-- Клавиши здесь (а не в after/plugin), чтобы telescope оставался ленивым
	keys = {
		{
			"<leader>pf",
			function()
				require("telescope.builtin").find_files()
			end,
			desc = "Telescope find files",
		},
		{
			"<C-p>",
			function()
				require("telescope.builtin").git_files()
			end,
			desc = "Git files search",
		},
		{
			"<leader>ps",
			function()
				require("telescope.builtin").grep_string({ search = vim.fn.input("Grep > ") })
			end,
			desc = "Grep string",
		},
		{
			"<leader>pg",
			"<cmd>Telescope live_grep<cr>",
			desc = "Live Grep",
		},
		{
			"<leader>pt",
			function()
				require("telescope.builtin").lsp_type_definitions()
			end,
			desc = "Type definitions (LSP)",
		},
	},
	opts = {
		-- defaults и pickers — соседи, оба на верхнем уровне
		defaults = {
			mappings = {
				n = {
					["<C-y>"] = function(prompt_bufnr)
						require("trouble.sources.telescope").open(prompt_bufnr)
					end,
				},
			},
		},
		pickers = {
			find_files = {
				-- `hidden = true` will still show the inside of `.git/` as it's not `.gitignore`d.
				find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
			},
		},
	},
}
