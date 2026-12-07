return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	cmd = "Gitsigns",
	config = function()
		local gitsigns = require("gitsigns")
		gitsigns.setup({
			signs = {
				add = { text = "┃" },
				change = { text = "┃" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
				untracked = { text = "┆" },
			},
			on_attach = function(buf)
				if vim.bo[buf].buftype ~= "" then
					return
				end
				local function map(key, action, desc)
					vim.keymap.set("n", key, action, { buffer = buf, desc = desc })
				end

				map("]h", function()
					gitsigns.nav_hunk("next", { target = "all" })
				end, "Next Git hunk")
				map("[h", function()
					gitsigns.nav_hunk("prev", { target = "all" })
				end, "Previous Git hunk")
				map("<leader>gh", gitsigns.preview_hunk, "Preview Git hunk")
				map("<leader>gd", function()
					gitsigns.diffthis("HEAD", { vertical = true, split = "aboveleft" })
				end, "Compare current buffer with HEAD")
			end,
		})
	end,
}
