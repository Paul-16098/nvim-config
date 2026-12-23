-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function(ft)
		local util = require("config.util")
		for _, value in ipairs(util.str.split(ft.match, ".")) do
			if util.table.contains(vim.g.spell_disabled_filetypes, value) then
				return
			end

			local lang_spellfile = vim.fs.normalize(
				vim.fs.joinpath(vim.fn.stdpath("data"), "site/spell/", "lang-" .. value .. ".utf-8.add")
			)
			local spellfile_dir = vim.fs.dirname(lang_spellfile)

			if vim.fn.isdirectory(spellfile_dir) == 0 then
				vim.fn.mkdir(spellfile_dir, "p")
			end
			if vim.fn.filereadable(lang_spellfile) == 0 then
				if vim.fn.writefile("", lang_spellfile) ~= 0 then
					vim.notify("Failed to create spellfile: " .. lang_spellfile, vim.log.levels.ERROR)
				else
					vim.notify("Created spellfile: " .. lang_spellfile, vim.log.levels.INFO)
				end
			end

			vim.opt_local.spellfile:prepend(lang_spellfile)
		end
	end,
})

vim.api.nvim_create_autocmd("User", {
	pattern = "PersistenceLoadPost",
	-- pattern = 'PersistenceLoadPost',
	once = true,
	command = "restart",
})
