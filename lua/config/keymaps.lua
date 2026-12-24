-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local set = vim.keymap.set

local function del(mode, k)
	local exists = true
	if type(mode) == "table" then
		for _, m in ipairs(mode) do
			if vim.fn.maparg(k, m) == "" then
				exists = false
				break
			end
		end
	else
		exists = vim.fn.maparg(k, mode) ~= ""
	end
	if exists then
		vim.keymap.del(mode, k)
	else
		vim.notify(string.format("Keymap %s not found in mode %s", k, mode), vim.log.levels.WARN)
	end
end

set("n", "<S-A-f>", function()
	---@diagnostic disable-next-line: undefined-global
	LazyVim.format({ force = true })
end, { desc = "Format" })

set({ "n", "i" }, "<C-PageUp>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
set({ "n", "i" }, "<C-PageDown>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })

del("n", "<leader>E")
set("n", "<C-.>", vim.lsp.buf.code_action, { desc = "Code Action" })

set("n", "<C-w>", "<cmd>:bd<cr>", { desc = "Close Window" })

del({ "n", "x" }, "j")
del({ "n", "x" }, "k")

set("n", "<C-/>", "gcc", { remap = true, desc = "Toggle comment" })
set("x", "<C-/>", "gc", { remap = true, desc = "Toggle comment" })

set("n", "k", vim.lsp.buf.hover, { desc = "Hover" })

set({ "n", "i" }, "<C-z>", "<cmd>:undo<cr>", { desc = "Undo" })
set({ "n", "i" }, "<C-S-z>", "<cmd>:redo<cr>", { desc = "Redo" })
set("n", "<C-n>", "<cmd>enew<CR>", { desc = "Create new buffer" })
set("i", "<C-BS>", "<C-w>", { desc = "Delete word backward" })
set("i", "<C-Del>", "<C-o>de", { desc = "Delete word forward" })

set({ "n", "x" }, "<C-Home>", "gg", { desc = "Go to file start" })
set({ "n", "x" }, "<C-End>", "G", { desc = "Go to file end" })
set({ "n", "x" }, "<C-Left>", "ge", { desc = "Move previous word end" })
set({ "n", "x" }, "<C-Right>", "w", { desc = "Move next word start" })

set({ "n", "x" }, "<PageUp>", "<C-b>", { desc = "Page Up" })
set({ "n", "x" }, "<PageDown>", "<C-f>", { desc = "Page Down" })

set("n", "<M-z>", "<leader>uw", { remap = true })

-- 移动行/选区：Normal、Visual、Insert 模式
local function make_rhs(dir, mode)
	local is_down = dir == "down"
	local sign = is_down and "+" or "-"
	local offset = is_down and "v:count1" or "(v:count1 + 1)"

	if mode == "n" then
		return ("<cmd>execute 'move .%s' . %s<CR>=="):format(sign, offset)
	elseif mode == "v" then
		local anchor = is_down and "'>" or "'<"
		return (":<C-u>execute \"'<,'>move %s%s\" . %s<CR>gv=gv"):format(anchor, sign, offset)
	else -- i
		local delta = is_down and "1" or "2"
		return ("<Esc><cmd>m .%s%s<CR>==gi"):format(sign, delta)
	end
end

local dirs = {
	{ key = "<A-down>", dir = "down", desc = "Down" },
	{ key = "<A-up>", dir = "up", desc = "Up" },
}

for _, d in ipairs(dirs) do
	for _, mode in ipairs({ "n", "v", "i" }) do
		set(mode, d.key, make_rhs(d.dir, mode), {
			silent = true,
			desc = ("Move %s %s"):format(mode == "v" and "Selection" or "Line", d.desc),
		})
	end
end

-- Bind Ctrl+Alt+Up / Ctrl+Alt+Down (Neovim uses <C-M-...> for Control + Alt)
set({ "n", "i" }, "<C-M-Up>", "Q<up>", { desc = "Add Multi-Cursor Above" })

set({ "n", "i" }, "<C-M-Down>", "Q<Down>", { desc = "Add Multi-Cursor Below" })

del("n", "<leader>us")

set("n", "<F2>", "<leader>cr", { remap = true })

set("n", "<C-down>", "<C-j>", { remap = true })
set("n", "<C-up>", "<C-k>", { remap = true })
del("n", "<C-h>")
del("n", "<C-l>")

set("n", "<C-t>", "<cmd>:ene<CR>")

del("n", "<leader>qq")
del("n", "<leader>qd")
del("n", "<leader>ql")
del("n", "<leader>qs")
del("n", "<leader>qS")
