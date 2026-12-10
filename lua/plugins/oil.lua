return {
	"stevearc/oil.nvim",
	cmd = "Oil",
	keys = {
		{ "<leader>e", function() require("oil").toggle_float() end, desc = "File explorer" },
	},
	opts = {
		float = {
			border = "rounded",
			padding = 2,
			max_width = 0.8,
			max_height = 0.8,
		},
		keymaps_help = {
			border = "rounded",
		},
	},
}
