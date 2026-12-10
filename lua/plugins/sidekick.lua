return {
	"folke/sidekick.nvim",
	opts = {
		nes = { enabled = false },
		cli = {
			tools = {
				agy = { cmd = { "agy" } },
			},
		},
	},
	keys = {
		{ "<leader>ss", function() require("sidekick.cli").toggle() end, desc = "Toggle agent CLI" },
		{ "<leader>sl", function() require("sidekick.cli").select() end, desc = "Select agent CLI" },
		{ "<leader>sd", function() require("sidekick.cli").close() end, desc = "Close agent CLI" },
		{
			"<leader>sc",
			function() require("sidekick.cli").toggle({ name = "claude", focus = true }) end,
			desc = "Toggle Claude Code",
		},
		{
			"<leader>st",
			function() require("sidekick.cli").send({ msg = "{this}" }) end,
			mode = { "n", "x" },
			desc = "Send this to agent",
		},
		{
			"<leader>sf",
			function() require("sidekick.cli").send({ msg = "{file}" }) end,
			mode = { "n", "x" },
			desc = "Send file to agent",
		},
		{ "<leader>sp", function() require("sidekick.cli").prompt() end, mode = { "n", "x" }, desc = "Send prompt to agent" },
	},
}
