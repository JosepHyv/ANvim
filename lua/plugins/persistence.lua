return {
	"folke/persistence.nvim",
	event = "BufReadPre",
	opts = {},
	keys = {
		{ "<leader>rs", function() require("persistence").load() end, desc = "Restore session" },
	},
}
