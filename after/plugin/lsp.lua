vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		local function has(cap)
			return client and client.server_capabilities and client.server_capabilities[cap]
		end

		if has("definitionProvider") then
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to definition" })
		end
		if has("referencesProvider") then
			vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find references" })
		end
		if has("hoverProvider") then
			vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover documentation" })
		end
		if has("codeActionProvider") then
			vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code actions" })
		end

		vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous diagnostic" })
		vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next diagnostic" })
	end,
})
