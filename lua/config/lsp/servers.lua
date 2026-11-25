local M = {}
function M.setup()
	vim.api.nvim_create_autocmd("LspAttach", {
		callback = function(args)
			local client = vim.lsp.get_client_by_id(args.data.client_id)
			if client and client.name == "clice" then
				client.server_capabilities.semanticTokensProvider = nil
			end
		end,
	})
	vim.lsp.enable({
		-- "clangd",
		"mcppls",
		"clice",
		"lua_ls",
		"pwsh",
		"gopls",
		"sourcekit-lsp",
		"basedpyright",
		"cue",
		"nu",
		"nil",
		"biome",
		"mojo",
	})
end
return M
