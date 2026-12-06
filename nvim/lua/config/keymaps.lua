vim.keymap.set("n", "-", "<cmd>Oil --float<CR>", { desc = "Open the parent directory in Oil" })

vim.keymap.set("n", "gl", function()
	vim.diagnostic.open_float()
end, { desc = "Open Diagnostics in Float" })

vim.keymap.set("n", "<leader>cf", function()
	require("conform").format()
end, { desc = "Format current file" })

vim.keymap.set("n", "<leader>l", "<cmd>Lazy<CR>", { desc = "Open Lazy.nvim" })

vim.keymap.set("n", "<leader>m", "<cmd>Mason<CR>", { desc = "Open Mason" })
vim.keymap.set("n", "<leader>ch", "<cmd>cd ~<CR>", { desc = "Set working directory to home", silent = true })
vim.keymap.set("n", "<leader>lc", "<cmd>cd ~/Documents/GitHub/Leetcode<CR>", { desc = "Set working directory to LeetCode", silent = true })

local function run_cpp_file()
	local source = vim.api.nvim_buf_get_name(0)
	if vim.bo.modified or vim.fn.filereadable(source) == 0 then
		vim.notify("Save the C++ file before running it", vim.log.levels.WARN)
		return
	end
	if vim.fn.executable("g++") == 0 then
		vim.notify("g++ is not available", vim.log.levels.WARN)
		return
	end

	local program = vim.fn.tempname()
	vim.cmd.new({ mods = { split = "botright" } })
	-- Pass paths as arguments, not as shell source. The binary does not belong in the project.
	local job = vim.fn.jobstart({ "/bin/sh", "-c", 'g++ "$1" -o "$2" && "$2"', "nvim-cpp", source, program }, {
		term = true,
		on_exit = function()
			vim.uv.fs_unlink(program)
		end,
	})
	if job <= 0 then
		vim.cmd.close()
		vim.notify("Unable to start the C++ terminal", vim.log.levels.ERROR)
		return
	end
	vim.cmd.startinsert()
end

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("UserCppRun", { clear = true }),
	pattern = "cpp",
	callback = function(event)
		vim.keymap.set("n", "<leader>r", run_cpp_file, { buffer = event.buf, desc = "Build and run current C++ file" })
		local previous = vim.b[event.buf].undo_ftplugin
		local undo = "silent! nunmap <buffer> <leader>r"
		vim.b[event.buf].undo_ftplugin = previous and (previous .. " | " .. undo) or undo
	end,
})
