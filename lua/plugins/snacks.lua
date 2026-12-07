return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		picker = { enabled = true },
		git = { enabled = true },
		notifier = { enabled = true },
	},
	keys = {
		{ "<leader> ", function() Snacks.picker.files() end, desc = "Find files" },
		{ "<leader>/", function() Snacks.picker.grep() end, desc = "Grep" },
		{ "<leader>,", function() Snacks.picker.buffers() end, desc = "Buffers" },
		{ "<leader>s", function() Snacks.picker.lsp_symbols() end, desc = "Document symbols" },
		{ "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
	},
}
