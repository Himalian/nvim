return {
	{
		"MeanderingProgrammer/render-markdown.nvim",
		opts = function()
			local colors = require("config.colors")
			return {
				file_types = { "markdown", "Avante" },
				heading = {
					backgrounds = colors.headings.backgrounds,
					foregrounds = colors.headings.foregrounds,
				},
				ignore = function(buf)
					local buftype = vim.api.nvim_get_option_value("buftype", { buf = buf })
					if buftype == "nofile" then
						return true
					end
					local win = vim.fn.bufwinid(buf)
					if win ~= -1 and vim.api.nvim_win_get_config(win).relative ~= "" then
						return true
					end
					return false
				end,
			}
		end,
	},
	{
		"OXY2DEV/markview.nvim",
		cond = false,
		lazy = true, -- Not Recommended
		ft = "markdown", -- If you decide to lazy-load anyway
		-- event = "VeryLazy",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
	},
}
