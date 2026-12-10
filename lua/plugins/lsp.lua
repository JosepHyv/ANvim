local servers = {
	"html",
	"ts_ls",
	"lua_ls",
	"gopls",
	"clangd",
	"rust_analyzer",
	"ruff",
}

local function on_attach(event)
	local map = function(lhs, rhs, desc)
		vim.keymap.set("n", lhs, rhs, { buffer = event.buf, desc = desc })
	end
	map("gd", vim.lsp.buf.definition, "Go to definition")
	map("gD", vim.lsp.buf.declaration, "Go to declaration")
	map("K", vim.lsp.buf.hover, "Hover")
	map("gK", vim.lsp.buf.signature_help, "Signature help")
	map("<leader>gd", function() Snacks.picker.lsp_definitions() end, "Definitions")
	map("<leader>fs", function() Snacks.picker.lsp_workspace_symbols() end, "Workspace symbols")
end

return {
	{
		"neovim/nvim-lspconfig",
		lazy = false,
		config = function()
			vim.lsp.enable(servers)
			vim.lsp.enable("copilot")
			vim.lsp.inline_completion.enable()
			vim.api.nvim_create_autocmd("LspAttach", { callback = on_attach })
		end,
	},
}
