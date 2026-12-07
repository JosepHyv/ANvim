return {
	"stevearc/oil.nvim",
	cmd = "Oil",
	keys = {
		{ "<leader>e", function() require("oil").toggle_float() end, desc = "File explorer" },
	},
	opts = {},
}
