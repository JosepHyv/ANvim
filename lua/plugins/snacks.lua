local function dismiss()
	Snacks.notifier.hide()
	vim.cmd("noh")
	vim.cmd("echo")
end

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
		{ "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
		{ "<leader>k", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
		{
			"<leader>p",
			function() Snacks.picker.commands({ layout = { preset = "vscode" } }) end,
			desc = "Command palette",
		},
		{ "<leader>n", function() Snacks.notifier.show_history() end, desc = "Notification history" },
		{ "<Esc>", dismiss, mode = "n", desc = "Dismiss notifications" },
	},
}
