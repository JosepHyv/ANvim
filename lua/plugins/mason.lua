return {
	{ "mason-org/mason.nvim", opts = {} },
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = {
			ensure_installed = {
				-- language servers
				"lua-language-server",
				"typescript-language-server",
				"html-lsp",
				"gopls",
				"clangd",
				"rust-analyzer",
				"ruff",
				"copilot-language-server",
				-- formatters
				"stylua",
				"black",
				"shfmt",
				"clang-format",
				"prettier",
			},
			auto_update = false,
			run_on_start = true,
		},
	},
}
