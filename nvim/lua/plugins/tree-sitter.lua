return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	config = function()
		-- Install parsers with :TSInstall and run :TSUpdate after updating the plugin.
		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
			pattern = {
				"c",
				"elixir",
				"heex",
				"help",
				"html",
				"javascript",
				"lua",
				"php",
				"query",
				"sql",
				"toml",
				"typescript",
				"vim",
				"yaml",
			},
			callback = function(event)
				local buf = event.buf
				local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
				local undo = {}

				-- Keep built-in highlighting and indentation when the parser is unavailable.
				if not vim.treesitter.highlighter.active[buf] then
					if not pcall(vim.treesitter.start, buf, lang) then
						return
					end
					undo[#undo + 1] = "call v:lua.vim.treesitter.stop()"
				end
				if #vim.treesitter.query.get_files(lang, "folds") > 0 then
					vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
					vim.wo[0][0].foldmethod = "expr"
					undo[#undo + 1] = "setlocal foldexpr< foldmethod<"
				end
				if #vim.treesitter.query.get_files(lang, "indents") > 0 then
					vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					undo[#undo + 1] = "setlocal indentexpr<"
				end
				if #undo > 0 then
					local previous = vim.b[buf].undo_ftplugin
					if previous and previous ~= "" then
						table.insert(undo, 1, previous)
					end
					vim.b[buf].undo_ftplugin = table.concat(undo, " | ")
				end
			end,
		})
	end,
}
