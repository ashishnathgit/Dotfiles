local function lsp_picker(picker)
	return function()
		require("fzf-lua")[picker]()
	end
end

local function setup_lsp_keymaps()
	local attach_group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true })
	local highlight_group = vim.api.nvim_create_augroup("UserLspReferences", { clear = true })
	local highlight_method = "textDocument/documentHighlight"

	vim.api.nvim_create_autocmd("LspAttach", {
		group = attach_group,
		callback = function(event)
			local bufnr = event.buf
			local function map(keys, callback, desc, mode)
				vim.keymap.set(mode or "n", keys, callback, { buffer = bufnr, desc = "LSP: " .. desc })
			end

			map("gd", lsp_picker("lsp_definitions"), "Go to definition")
			map("grr", lsp_picker("lsp_references"), "Find references")
			map("gI", lsp_picker("lsp_implementations"), "Go to implementation")
			map("gD", vim.lsp.buf.declaration, "Go to declaration")
			map("<leader>D", lsp_picker("lsp_typedefs"), "Go to type definition")
			map("<leader>ds", lsp_picker("lsp_document_symbols"), "Find document symbols")
			map("<leader>ws", lsp_picker("lsp_live_workspace_symbols"), "Find workspace symbols")
			map("<leader>cn", vim.lsp.buf.rename, "Rename symbol")
			map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "x" })

			local client = vim.lsp.get_client_by_id(event.data.client_id)
			if client and client:supports_method("textDocument/inlayHint", bufnr) then
				map("<leader>th", function()
					local filter = { bufnr = bufnr }
					vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
				end, "Toggle buffer inlay hints")
			end

			if client and client:supports_method(highlight_method, bufnr) then
				vim.api.nvim_clear_autocmds({ group = highlight_group, buffer = bufnr })
				vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
					group = highlight_group,
					buffer = bufnr,
					callback = vim.lsp.buf.document_highlight,
				})
				vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
					group = highlight_group,
					buffer = bufnr,
					callback = vim.lsp.buf.clear_references,
				})
			end
		end,
	})

	vim.api.nvim_create_autocmd("LspDetach", {
		group = attach_group,
		callback = function(event)
			for _, client in ipairs(vim.lsp.get_clients({ bufnr = event.buf, method = highlight_method })) do
				if client.id ~= event.data.client_id then
					return
				end
			end
			vim.api.nvim_clear_autocmds({ group = highlight_group, buffer = event.buf })
			vim.api.nvim_buf_call(event.buf, vim.lsp.buf.clear_references)
		end,
	})
end

return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{ "williamboman/mason.nvim", opts = {} },
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		{ "j-hui/fidget.nvim", opts = {} },
		"saghen/blink.cmp",
	},
	config = function()
		setup_lsp_keymaps()

		vim.diagnostic.config({
			severity_sort = true,
			float = { border = "rounded", source = "if_many" },
			underline = { severity = vim.diagnostic.severity.ERROR },
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = " ",
					[vim.diagnostic.severity.WARN] = " ",
					[vim.diagnostic.severity.INFO] = " ",
					[vim.diagnostic.severity.HINT] = "💡",
				},
			},
			virtual_text = { source = "if_many", spacing = 2 },
		})

		-- Provision tools explicitly with :MasonToolsInstall; installing a tool does not enable an LSP.
		require("mason-tool-installer").setup({
			ensure_installed = { "lua-language-server", "stylua" },
			run_on_start = false,
		})
		require("mason-lspconfig").setup({ automatic_enable = false })

		vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
		vim.lsp.enable("lua_ls")
	end,
}
