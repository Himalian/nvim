local M = {}
function M.setup()
	vim.api.nvim_create_autocmd("LspAttach", {
		callback = function(args)
			local client = vim.lsp.get_client_by_id(args.data.client_id)
			if client and (client.name == "clice" or client.name == "mcppls") then
				client.server_capabilities.semanticTokensProvider = nil
			end
		end,
	})
	vim.lsp.config("clice", {
		on_init = function(client, _)
			local orig_request = client.request
			client.request = function(self, method, params, handler, bufnr)
				if method == "textDocument/signatureHelp" and type(handler) == "function" then
					local orig_handler = handler
					handler = function(err, result, ctx, config)
						-- Ignore ContentModified error
						if err and (err.code == -32801 or err.code_name == "ContentModified") then
							return
						end
						return orig_handler(err, result, ctx, config)
					end
				end
				return orig_request(self, method, params, handler, bufnr)
			end
		end,
	})
	vim.lsp.enable({
		-- "clangd",
		-- "mcppls",
		"clice",
		"lua_ls",
		"pwsh",
		"gopls",
		"sourcekit-lsp",
		-- "basedpyright",
		"cue",
		"nu",
		"nil",
		"biome",
		"mojo",
	})
end
return M
