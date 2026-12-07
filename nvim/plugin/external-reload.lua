local function check_file_changes(buf)
	local name = vim.api.nvim_buf_get_name(buf)
	if vim.bo[buf].buftype ~= "" or name == "" or name:match("^%a[%w+.-]*://") then
		return
	end

	-- Let 'autoread' update clean buffers and keep Neovim's conflict prompt for unsaved edits.
	vim.cmd.checktime({ args = { tostring(buf) } })
end

-- Supplement Neovim's focus checks when the terminal doesn't report a pane switch.
vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold" }, {
	group = vim.api.nvim_create_augroup("UserExternalReload", { clear = true }),
	desc = "Check for external file changes on buffer entry or normal-mode idle",
	callback = function(event)
		-- Don't interrupt idle review with a conflict prompt; buffer entry and manual checks still warn.
		if event.event == "CursorHold" and vim.bo[event.buf].modified then
			return
		end
		check_file_changes(event.buf)
	end,
})

vim.keymap.set("n", "<leader>cr", function()
	check_file_changes(vim.api.nvim_get_current_buf())
end, { desc = "Check current file for external changes" })
