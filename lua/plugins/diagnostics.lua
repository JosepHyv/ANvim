return {
	"rachartier/tiny-inline-diagnostic.nvim",
	event = "VeryLazy",
	priority = 1000,
	opts = {
		preset = "ghost",
		transparent_cursor_line = true,
		use_icons_from_diagnostic = true,
		show_all_diags_on_cursorline = false,
	},
	config = function(_, opts)
		require("tiny-inline-diagnostic").setup(opts)
		-- The plugin draws diagnostics inline; the native virtual text would double it.
		vim.diagnostic.config({ virtual_text = false })
	end,
}
