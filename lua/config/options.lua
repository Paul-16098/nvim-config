-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.sh = "nu"
vim.opt.shelltemp = false
vim.opt.shellredir = "out+err> %s"
vim.opt.shellcmdflag = "--stdin --no-newline -c"
vim.opt.shellxescape = ""
vim.opt.shellxquote = ""
vim.opt.shellquote = ""
vim.opt.shellcmdflag = "-c"

if vim.loop.os_uname().sysname == "Windows_NT" then
	vim.g.clipboard = "win32yank"
end

vim.g.snacks_animate = false

vim.opt.list = true
vim.opt.listchars = {
	space = "·",
	nbsp = "⍽",
	tab = "→·",
}

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false
vim.opt.softtabstop = 4

vim.opt.virtualedit = "onemore"
vim.opt.whichwrap = "<,>,[,]"
vim.opt.winborder = "rounded"

vim.opt.spell = true
vim.opt.spelllang = { "en", "cjk" }
vim.opt.spelloptions = "camel"
vim.opt.spellfile = vim.fn.stdpath("data") .. "/site/spell/en.utf-8.add"
vim.g.spell_disabled_filetypes = {
	"",
	"noice",
	"snacks_notif",
	"blink-cmp-menu",
	"snacks_layout_box",
	"snacks_picker_input",
	"snacks_picker_list",
	"snacks_picker_preview",
	"snacks_win_backdrop",
	"snacks_terminal",
	"snacks_win_backdrop",
	"flash_prompt",
	"blink-cmp-documentation",
	"yazi",
	"snacks_input",
	"trouble",
	"lazy",
	"help",
	"lazy_backdrop",
	"checkhealth",
	"OverseerForm",
	"OverseerOutput",
	"snacks_win",
	"snacks_win_help",
	"OverseerList",
	"bigfile",
	"qf",
}

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_nvim_dir_plugin = 1

vim.opt.scrolloff = 9

vim.opt.wrap = true
vim.opt.breakindent = true

vim.opt.showcmdloc = "statusline"

vim.opt.inccommand = "split"

vim.o.exrc = true

vim.g.lazyvim_blink_main = true
