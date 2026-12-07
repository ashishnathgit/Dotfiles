return {
	"lukas-reineke/indent-blankline.nvim",
	main = "ibl",
	event = { "BufReadPost", "BufNewFile" },
	opts = {
		indent = { char = "│" },
		scope = { show_end = false, highlight = { "Function", "Label" } },
	},
}
