-- Reload buffers the agent rewrote on disk.
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
	command = "checktime",
})

-- Legacy look: no CursorLine background, grey numbers, yellow current line.
-- Reapplied on every switch so it survives a colorscheme change.
vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "*",
	callback = function()
		vim.api.nvim_set_hl(0, "CursorLine", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "LineNr", { fg = "#999999" })
		vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#fafa07", bold = true })
	end,
})
