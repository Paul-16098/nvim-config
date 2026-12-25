---@type LazySpec
return {
	"noir4y/comment-translate.nvim",
	cmd = {
		"CommentTranslateHealth",
		"CommentTranslateHover",
		"CommentTranslateHoverToggle",
		"CommentTranslateReplace",
		"CommentTranslateSetup",
		"CommentTranslateToggle",
		"CommentTranslateUpdate",
	},
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	---@module "comment-translate"
	---@type CommentTranslateConfig
	---@diagnostic disable: missing-fields
	opts = {
		translate_service = "google",
		llm = {
			provider = "ollama",
			model = "Hy-MT3-7B-heresy-ara-GGUF-Q4_K_M",
		},

		hover = {
			enabled = false,
		},
		immersive = {
			enabled = false,
		},
		keymaps = {
			hover = false,
			hover_manual = false,
			replace = false,
			toggle = false,
		},
	},
}
