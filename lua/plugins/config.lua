vim.api.nvim_create_autocmd('User', {
	pattern = 'PersistenceLoadPost',
	-- pattern = 'PersistenceLoadPost',
	once = true,
	command = 'restart'
})


---@type LazySpec
return {
	{
		"akinsho/bufferline.nvim",
		---@module "bufferline"
		---@type bufferline.UserConfig
		opts = { options = { always_show_bufferline = true } },
	},
	-- { "stevearc/conform.nvim", opts = {} },
	{
		"folke/snacks.nvim",
		---@module "snacks"
		---@type snacks.Config
		opts = {
			explorer = {
				enabled = false,
			},
			indent = {
				enabled = false,
			},
			picker = {
				sources = {
					projects = {
						patterns = { ".git", ".venv", ".github", ".gitignore", "pyproject.toml" },
						dev = { "~\\Documents\\git" },
					},
				}
			}
		},
		keys = {
			{ "<leader>e", false }
		}
	},
	{
		"neovim/nvim-lspconfig",
		---@module "lspconfig"
		opts = {
			codelens = {
				enabled = true
			},
			---@type vim.diagnostic.Opts
			diagnostics = {
				severity_sort = true,
				update_in_insert = true,

				virtual_lines = {
					current_line = true,
				},
				virtual_text = {
					current_line = false,
					severity = { min = vim.diagnostic.severity.WARN }
				},
			},
		}
	},
	{
		"nvim-treesitter/nvim-treesitter",
		opts = {
			install = {
				compilers = { "cl" },
			},
		}
	},
	{
		"smjonas/inc-rename.nvim",
		opts = {
			save_in_cmdline_history = false
		}
	}
}
