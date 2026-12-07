-- Go is absent on purpose: gopls formats it, and `lsp_format = "fallback"`
-- already runs it after the filetype formatters.
return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "black" },
			sh = { "shfmt" },
			c = { "clang-format" },
			cpp = { "clang-format" },
			html = { "prettier" },
			javascript = { "prettier" },
			typescript = { "prettier" },
			javascriptreact = { "prettier" },
			typescriptreact = { "prettier" },
			["*"] = { "trim_whitespace" },
		},
		formatters = {
			["clang-format"] = {
				args = { "-style=Google" },
			},
		},
	},
	config = function(_, opts)
		require("conform").setup(opts)
		vim.api.nvim_create_autocmd("BufWritePre", {
			callback = function(args)
				require("conform").format({
					bufnr = args.buf,
					timeout_ms = 500,
					lsp_format = "fallback",
					async = true,
				})
			end,
		})
	end,
}
