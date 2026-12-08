return {
	"esmuellert/codediff.nvim",
	cmd = "CodeDiff",
	keys = {
		{ "<leader>dv", "<cmd>CodeDiff<cr>", desc = "Diff view" },
	},
	opts = {
		keymaps = {
			view = {
				-- Defaults use <leader>b and <leader>e, which shadow our buffer
				-- and explorer mappings inside the diff.
				toggle_explorer = "<leader>db",
				focus_explorer = "<leader>de",
			},
		},
	},
}
