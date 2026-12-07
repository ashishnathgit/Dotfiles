return {
	"stevearc/oil.nvim",
	-- Oil must be ready when an editor session starts with a directory argument.
	lazy = false,
	dependencies = { { "echasnovski/mini.icons", opts = {} } },
	keys = { { "-", "<cmd>Oil --float<CR>", desc = "Open the parent directory in Oil" } },
	opts = {},
}
