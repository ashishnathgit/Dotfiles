return {
	{
		"craftzdog/solarized-osaka.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			transparent = true,
			terminal_colors = false, -- Leave terminal colors to the host.
			styles = { sidebars = "transparent", floats = "dark" },
		},
		config = function(_, opts)
			local ok, err = pcall(function()
				require("solarized-osaka").setup(opts)
				vim.cmd.colorscheme("solarized-osaka-vivid")
			end)
			if not ok then
				vim.cmd.colorscheme("vscode")
				vim.notify("Solarized Osaka could not load: " .. tostring(err), vim.log.levels.WARN)
			end
		end,
	},
	{
		"Mofiqul/vscode.nvim",
		lazy = true, -- Available via :colorscheme vscode without loading it at startup.
		main = "vscode",
		opts = {
			style = "dark",
			transparent = false,
			clear_in_editor = true,
			italic_comments = true,
			underline_links = true,
			disable_nvimtree_bg = true,
			group_overrides = {
				BufferLineIndicatorSelected = { fg = "#007ACC" },
			},
		},
	},
}
