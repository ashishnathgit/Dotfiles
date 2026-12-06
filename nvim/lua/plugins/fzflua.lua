return {
	"ibhagwan/fzf-lua",
	-- optional for icon support
	-- dependencies = { "nvim-tree/nvim-web-devicons" },
	-- or if using mini.icons/mini.nvim
	dependencies = { "echasnovski/mini.icons" },
	opts = {},
	keys = {
		{
			"<leader>ff",
			function()
				require("fzf-lua").files()
			end,
			desc = "Find files in project directory",
		},

		{
			"<leader>fg",
			function()
				require("fzf-lua").live_grep()
			end,
			desc = "Find by grepping in project directory",
		},

		{
			"<leader>fc",
			function()
				require("fzf-lua").files({ cwd = vim.fn.stdpath("config") })
			end,
			desc = "Find in neovim configuration",
		},

		{
			"<leader>fh",
			function()
				require("fzf-lua").helptags()
			end,
			desc = "[F]ind [H]elp",
		},

		{
			"<leader>fk",
			function()
				require("fzf-lua").keymaps()
			end,
			desc = "[F]ind [K]eymaps",
		},
		{
			"<leader>dd",
			function()
				require("fzf-lua").diagnostics_document()
			end,
			desc = "Find diagnostics in current buffer",
		},
		{
			"<leader>dw",
			function()
				require("fzf-lua").diagnostics_workspace()
			end,
			desc = "Find diagnostics across loaded buffers",
		},
		{
			"<leader>gs",
			function()
				require("fzf-lua").git_status({
					cwd = vim.fs.root(0, ".git"),
					-- Review files without the default stage, unstage, and reset shortcuts.
					actions = { left = false, right = false, ["ctrl-x"] = false },
				})
			end,
			desc = "Review changed Git files",
		},
	},
}
