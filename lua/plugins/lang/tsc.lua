---@type LazySpec
return {
	"neovim/nvim-lspconfig",
	opts = {
		servers = {
			tsc = {
				settings = {
					["js/ts"] = {
						inlayHints = {
							variableTypes = { enabled = true },
							functionLikeReturnTypes = { enabled = true }
						},
					},
				},
			},
		},
	},
}
