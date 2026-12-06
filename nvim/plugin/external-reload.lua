local function check_file_changes(buf)
	local name = vim.api.nvim_buf_get_name(buf)
	if vim.bo[buf].buftype ~= "" or name == "" or name:match("^%a[%w+.-]*://") then
		return
	end

	-- Let 'autoread' update clean buffers and keep Neovim's conflict prompt for unsaved edits.
	vim.cmd.checktime({ args = { tostring(buf) } })
end

-- Neovim already checks on focus return; also check when changing buffers without leaving the pane.
vim.api.nvim_create_autocmd("BufEnter", {
	group = vim.api.nvim_create_augroup("UserExternalReload", { clear = true }),
	desc = "Check the entered file for external changes",
	callback = function(event)
		check_file_changes(event.buf)
	end,
})

vim.keymap.set("n", "<leader>cr", function()
	check_file_changes(vim.api.nvim_get_current_buf())
end, { desc = "Check current file for external changes" })
