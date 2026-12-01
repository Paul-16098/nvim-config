-- https://github.com/moznion/cccc
vim.api.nvim_create_user_command("Cccc", function(args)
	local target
	if #args.fargs == 0 then
		local name = vim.api.nvim_buf_get_name(0)
		if name == "" then
			vim.notify("cccc: buffer has no name; pass a path", vim.log.levels.ERROR)
			return
		end
		target = { vim.fn.fnamemodify(name, ":p") }
	else
		target = args.fargs
	end

	local cmd = { "cccc", args.bang and "--no-cache" or "--cache" }
	vim.list_extend(cmd, target)

	local output = vim.fn.system(cmd)
	local ok, d = pcall(vim.json.decode, output)
	if not ok or type(d) ~= "table" or type(d.files) ~= "table" then
		vim.notify("cccc failed: " .. output, vim.log.levels.ERROR)
		return
	end

	---@type vim.quickfix.entry[]
	local qf = {}
	local add
	add = function(path, fn)
		table.insert(qf, {
			filename = path,
			lnum = fn.line,
			text = string.format("[%s] %s — cognitive: %d, cyclomatic: %d",
				fn.kind, fn.name, fn.cognitive, fn.cyclomatic),
			type = fn.cognitive >= 15 and "E" or fn.cognitive < 5 and "I" or "W",
		})
		for _, child in ipairs(fn.children or {}) do add(path, child) end
	end
	for _, file in ipairs(d.files) do
		for _, fn in ipairs(file.functions or {}) do
			add(file.path, fn)
		end
	end

	-- 按 cognitive 降序，:cfirst 直接跳到最复杂的函数
	table.sort(qf, function(a, b)
		return (tonumber(a.text:match("cognitive: (%d+)")) or 0)
			> (tonumber(b.text:match("cognitive: (%d+)")) or 0)
	end)

	vim.fn.setqflist({}, "r", { title = "cccc", items = qf })
	local ok_trouble, trouble = pcall(require, "trouble")
	if ok_trouble then trouble.open("quickfix") else vim.cmd("copen") end
end, { nargs = "*", bang = true, complete = "file", desc = "cccc in quickfix" })

vim.keymap.set("n", "<leader>xc", "<cmd>Cccc .<cr>", { desc = "cccc project" })
vim.keymap.set("n", "<leader>xC", "<cmd>Cccc<cr>", { desc = "cccc current file" })
