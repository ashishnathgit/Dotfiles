return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},

		config = function()
			require("neo-tree").setup({
				window = {
					width = 25, -- VS Code thin layout width
				},
				hide_root_node = true, -- Removes the bulky top directory name header
				retain_hidden_root_indent = false, -- Flushes text completely to the left

				filesystem = {
					hijack_netrw_behavior = "disabled", -- Let Oil handle directory buffers.
					-- Keep the tree stable when switching files; :Neotree reveal locates the current file.
					follow_current_file = { enabled = false },
					filtered_items = {
						hide_by_name = { ".DS_Store", "thumbs.db", "node_modules", "dist", "build" },
					},
					use_libuv_file_watcher = true,

					-- Space-saving components layout
					components = {
						-- Hides git icons next to file names to prevent clipping/wrapping
						git_status = function()
							return {}
						end,
					},
				},

				default_component_configs = {
					indent = {
						indent_size = 1, -- Reduces spacing gap per subdirectory level
						padding = 0, -- Removes extra spacing margins
					},
					icon = {
						folder_closed = "",
						folder_open = "",
						folder_empty = "  ",
					},
					name = {
						trailing_slash = false,
						use_git_status_colors = true, -- Keeps text colors for Git modifications instead of bulky icons
					},
				},
			})
			vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle file explorer", silent = true })
		end,
	},
}
