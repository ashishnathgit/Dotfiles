local function file_path()
	local name = vim.api.nvim_buf_get_name(0)
	if vim.bo.buftype ~= "" or name == "" or name:match("^%a[%w+.-]*://") then
		vim.notify("No file path for this buffer", vim.log.levels.WARN)
		return
	end

	local root = vim.fs.root(name, ".git") or vim.fn.getcwd()
	return vim.fs.relpath(root, name) or name
end

local function copy(text, message)
	if vim.fn.has("clipboard") == 0 or vim.fn.setreg("+", text, "v") ~= 0 then
		vim.notify("Unable to copy: no working system clipboard", vim.log.levels.WARN)
		return
	end
	vim.notify(message)
end

vim.keymap.set("n", "<leader>yf", function()
	local path = file_path()
	if path then
		copy(path, "Copied file path")
	end
end, { desc = "Copy project-relative file path" })

vim.keymap.set("n", "<leader>yl", function()
	local path = file_path()
	if path then
		copy(path .. ":" .. vim.fn.line("."), "Copied file and line")
	end
end, { desc = "Copy file and current line" })

vim.keymap.set("x", "<leader>yc", function()
	local path = file_path()
	if not path then
		return
	end

	local anchor, cursor = vim.fn.getpos("v"), vim.fn.getpos(".")
	local lines = vim.fn.getregion(anchor, cursor, { type = vim.fn.mode() })
	if #lines == 0 then
		return
	end
	local first = math.min(anchor[2], cursor[2])
	local last = first + #lines - 1
	local location = path .. ":" .. first .. (last > first and "-" .. last or "")
	local code = table.concat(lines, "\n")

	-- Keep the Markdown block intact if the selection already contains backticks.
	local width = 3
	for run in code:gmatch("`+") do
		width = math.max(width, #run + 1)
	end
	local fence = string.rep("`", width)
	local language = vim.bo.filetype:match("^[%w_+-]+$") or ""
	copy(table.concat({ location, "", fence .. language, code, fence }, "\n"), "Copied selection with file context")
end, { desc = "Copy selection with file and line range" })
