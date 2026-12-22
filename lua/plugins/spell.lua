---@type LazySpec
return {
	"chaneyzorn/spellwand.nvim",
	event = "LazyFile",
	config = function(self, opts)
		vim.lsp.config("spellwand", { settings = {
			spellwand = opts,
		} })
		vim.lsp.enable("spellwand")
	end,
	---@module "spellwand"
	---@type spellwand.LspConfig
	---@diagnostic disable-next-line: missing-fields
	opts = {
		strategies = { "treesitter" },
		cond = function(bufnr)
			local bo = vim.bo[bufnr]
			local win = vim.fn.bufwinid(bufnr)
			if win == -1 then
				vim.notify("Buffer " .. bufnr .. " is not displayed in any window", vim.log.levels.WARN)
				win = vim.api.nvim_get_current_win()
			end
			local wo = vim.wo[win]

			if bo.readonly then
				return false
			end
			if require("config.util").table.contains(vim.g.spell_disabled_filetypes, bo.filetype) then
				return false
			end
			return wo.spell
		end,
	},
}
