return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		-- optional but recommended
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	},
	opts = {
		pickers = {
			find_files = {
				-- `hidden = true` will still show the inside of `.git/` as it's not `.gitignore`d.
				find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
			},
			defaults = {
				mappings = {
					n = {
						["<C-y>"] = function(prompt_bufnr)
							require("trouble.sources.telescope").open(prompt_bufnr)
						end,
					},
				},
			},
		},
	},
}
