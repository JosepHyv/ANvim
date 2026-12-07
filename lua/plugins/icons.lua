return {
	"nvim-mini/mini.icons",
	lazy = false,
	config = function(_, opts)
		require("mini.icons").setup(opts)
		-- One icon source for oil, lualine and anything else asking for devicons.
		require("mini.icons").mock_nvim_web_devicons()
	end,
}
