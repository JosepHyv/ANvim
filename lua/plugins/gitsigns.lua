return {
	"lewis6991/gitsigns.nvim",
	opts = {},
	keys = {
		{ "<leader>gb", function() require("gitsigns").blame_line({ full = true }) end, desc = "Blame line" },
		{ "<leader>gB", function() require("gitsigns").blame() end, desc = "Blame buffer" },
		{ "<leader>gs", function() require("gitsigns").stage_buffer() end, desc = "Stage buffer" },
		{ "<leader>gh", function() require("gitsigns").stage_hunk() end, desc = "Stage hunk" },
		{ "<leader>go", function() require("gitsigns").show() end, desc = "Show commit for line" },
	},
}
