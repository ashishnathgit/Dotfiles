return {
	"esmuellert/codediff.nvim",
	tag = "v4.2.2", -- Keep this in sync with the installed native diff library.
	cmd = "CodeDiff",
	keys = {
		{ "<leader>gr", "<cmd>CodeDiff<CR>", desc = "Review repository changes" },
		{ "<leader>gR", "<cmd>CodeDiff --staged<CR>", desc = "Review staged changes" },
	},
	init = function()
		-- Require explicit native-library installation rather than downloading during review.
		vim.env.VSCODE_DIFF_NO_AUTO_INSTALL = "1"
		vim.env.CODEDIFF_WATCHER_NO_AUTO_INSTALL = "1"
	end,
	opts = {
		explorer = { auto_refresh = false }, -- Refresh with R instead of polling the repository.
		keymaps = {
			-- Review first; leave staging and discarding to deliberate Git commands.
			view = {
				focus_explorer = false, -- Keep <leader>e for Neo-tree.
				toggle_stage = false,
				stage_hunk = false,
				unstage_hunk = false,
				discard_hunk = false,
			},
			explorer = { stage_all = false, unstage_all = false, restore = false },
		},
	},
}
