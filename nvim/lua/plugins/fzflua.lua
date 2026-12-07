return {
	"ibhagwan/fzf-lua",
	dependencies = { "echasnovski/mini.icons" },
	init = function()
		local previous_select = vim.ui.select
		local function select(...)
			require("fzf-lua")
			local picker = vim.ui.select
			return (picker == select and previous_select or picker)(...)
		end
		vim.ui.select = select
	end,
	opts = function()
		local defaults = require("fzf-lua.defaults").defaults
		local fd_excludes, rg_excludes = {}, {}
		for _, dir in ipairs({ "node_modules", "dist", "build" }) do
			fd_excludes[#fd_excludes + 1] = "--exclude " .. vim.fn.shellescape(dir .. "/")
			rg_excludes[#rg_excludes + 1] = "--glob " .. vim.fn.shellescape("!**/" .. dir .. "/**")
		end
		local ignore_rg = table.concat(rg_excludes, " ")

		return {
			ui_select = {},
			files = {
				fd_opts = defaults.files.fd_opts .. " " .. table.concat(fd_excludes, " "),
				rg_opts = ignore_rg .. " " .. defaults.files.rg_opts,
			},
			-- Keep fzf-lua's trailing -e immediately before the search pattern.
			grep = { rg_opts = ignore_rg .. " " .. defaults.grep.rg_opts },
		}
	end,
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
