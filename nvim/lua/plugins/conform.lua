return {
	"stevearc/conform.nvim",
	lazy = false, -- Register format-on-save before any formatting key is used.
	keys = {
		{
			"<leader>cf",
			function()
				require("conform").format()
			end,
			desc = "Format current file",
		},
		{
			"<leader>tf",
			function()
				local disabled = not vim.b.format_on_save_disabled
				vim.b.format_on_save_disabled = disabled
				vim.notify("Format on save " .. (disabled and "disabled" or "enabled") .. " for this buffer")
			end,
			desc = "Toggle format on save for current buffer",
		},
	},
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "isort", "black" },
			rust = { "rustfmt" },
			javascript = { "prettierd", "prettier", stop_after_first = true },
		},
		default_format_opts = { lsp_format = "fallback" },
		format_on_save = function(buf)
			if vim.b[buf].format_on_save_disabled then
				return
			end
			return { timeout_ms = 500 }
		end,
	},
}
