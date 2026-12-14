---@type LazySpec
return {
	"saghen/blink.cmp",
	-- event = "VeryLazy",
	dependencies = {
		'saghen/blink.lib',
	},
	build = function()
		-- build the fuzzy matcher, optionally add a timeout to `pwait(timeout_ms)`
		-- you can use `gb` in `:Lazy` to rebuild the plugin as needed
		require('blink.cmp').build():pwait()
	end,
}
