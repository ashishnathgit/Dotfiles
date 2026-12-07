vim.api.nvim_create_user_command("Lazygit", function()
	if vim.fn.executable("lazygit") == 0 then
		vim.notify("Lazygit is not installed or not on PATH", vim.log.levels.WARN)
		return
	end

	local root = vim.fs.root(0, ".git") or vim.fs.root(vim.fn.getcwd(), ".git")
	if not root then
		vim.notify("No Git worktree found", vim.log.levels.WARN)
		return
	end

	-- Run in the active worktree without changing Neovim's working directory.
	vim.cmd.tabnew()
	local job = vim.fn.jobstart({ "lazygit" }, { cwd = root, term = true })
	if job <= 0 then
		vim.cmd.tabclose()
		vim.notify("Unable to start Lazygit", vim.log.levels.ERROR)
		return
	end
	vim.cmd.startinsert()
end, { desc = "Open Lazygit in the current worktree" })
