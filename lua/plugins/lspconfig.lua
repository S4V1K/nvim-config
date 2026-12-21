-- lua/plugins/lspconfig.lua
-- Базовые LSP-маппинги переехали сюда из after/plugin/lsp.lua.
-- Сами конфиги серверов — в lsp/ (каталоге на rtp), включаются mason-lspconfig.
return {
	"neovim/nvim-lspconfig",
	config = function()
		vim.api.nvim_create_autocmd("LspAttach", {
			callback = function(args)
				local client = vim.lsp.get_client_by_id(args.data.client_id)
				local buf = args.buf

				local function has(cap)
					return client and client.server_capabilities and client.server_capabilities[cap]
				end

				local map = function(modes, lhs, rhs, desc)
					vim.keymap.set(modes, lhs, rhs, { buffer = buf, desc = desc })
				end

				if has("definitionProvider") then
					map("n", "gd", vim.lsp.buf.definition, "Go to definition")
				end
				if has("referencesProvider") then
					map("n", "gr", vim.lsp.buf.references, "Find references")
				end
				if has("hoverProvider") then
					map("n", "K", vim.lsp.buf.hover, "Hover documentation")
				end
				if has("declarationProvider") then
					map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
				end
				if has("implementationProvider") then
					map({ "n", "v" }, "gi", vim.lsp.buf.implementation, "Go to implementation")
				end
				if has("renameProvider") then
					map("n", "<leader>rn", vim.lsp.buf.rename, "Rename")
				end
				if has("formattingProvider") or has("rangeFormattingProvider") then
					map({ "n", "v" }, "<leader>f", function()
						vim.lsp.buf.format({ async = true })
					end, "Format (LSP)")
				end

				-- goto_prev/goto_next deprecated в 0.13, каноничный способ — jump()
				map("n", "[d", function()
					vim.diagnostic.jump({ count = -1, float = true })
				end, "Previous diagnostic")
				map("n", "]d", function()
					vim.diagnostic.jump({ count = 1, float = true })
				end, "Next diagnostic")
			end,
		})
	end,
}
