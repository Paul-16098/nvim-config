---@type LazySpec
return {
	{
		"stevearc/conform.nvim",
		---@module "conform"
		---@type conform.setupOpts
		opts = {
			formatters_by_ft = {
				nu = { "nufmt" },
			},
			formatters = {
				nufmt = {
					command = "nufmt",
					args = { "$FILENAME" },
					stdin = false,
				},
			},
		},
	},
	{
		"mfussenegger/nvim-dap",
		config = function()
			local dap = require('dap')

			dap.adapters.nu = {
				type = 'executable',
				command = 'nu',
				args = { '--dap' },
			}

			dap.configurations.nu = {
				{
					type = 'nu',
					request = 'launch',
					name = 'Debug this script',
					program = '${file}',
				},
			}
		end,
	}
}
