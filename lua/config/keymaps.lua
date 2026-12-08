local map = vim.keymap.set

local function delete_buffer()
	local buf = vim.api.nvim_get_current_buf()
	if vim.bo[buf].modified then
		if vim.fn.confirm("Buffer has unsaved changes. Delete anyway?", "&Yes\n&No", 2) ~= 1 then
			return
		end
		vim.cmd("bd!")
		return
	end
	vim.cmd("bd")
end

-- Copy a path an agent can resolve: `lua/config/options.lua#L12`.
local function copy_path(absolute)
	local path = vim.api.nvim_buf_get_name(0)
	if path == "" then
		return
	end
	if not absolute then
		path = vim.fn.fnamemodify(path, ":.")
	end
	local text = ("%s#L%d"):format(path, vim.api.nvim_win_get_cursor(0)[1])
	vim.fn.setreg("+", text)
	vim.notify(text)
end

-- Copy a selection as a markdown block with its origin, ready to paste.
local function copy_code_block()
	local first, last = vim.fn.line("v"), vim.fn.line(".")
	if first > last then
		first, last = last, first
	end
	local lines = vim.api.nvim_buf_get_lines(0, first - 1, last, false)
	local file = vim.fn.expand("%:.")
	local block = {
		('```%s filename="%s" line=%d'):format(vim.bo.filetype, file, first),
		unpack(lines),
		"```",
	}
	vim.fn.setreg("+", table.concat(block, "\n"))
	vim.notify(("%s:%d-%d"):format(file, first, last))
end

-- Hybrid line numbers (relative + absolute on the cursor line) to plain absolute.
local function toggle_relative_number()
	vim.opt.relativenumber = not vim.opt.relativenumber:get()
end

map({ "n", "v" }, "<leader>a", "gg<S-v>G", { desc = "Select all" })
map({ "n", "v" }, "<leader>|", ":vsplit<CR>", { desc = "Split vertical" })
map({ "n", "v" }, "<leader>-", ":split<CR>", { desc = "Split horizontal" })
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save file" })
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit all" })
map("n", "<leader>un", toggle_relative_number, { desc = "Toggle relative line numbers" })

map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<leader>bb", "<cmd>e #<cr>", { desc = "Other buffer" })
map("n", "<leader>bd", delete_buffer, { desc = "Delete buffer" })

map("n", "<C-h>", "<C-w><left>", { desc = "Window left" })
map("n", "<C-l>", "<C-w><right>", { desc = "Window right" })
map("n", "<C-k>", "<C-w><up>", { desc = "Window up" })
map("n", "<C-j>", "<C-w><down>", { desc = "Window down" })

map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })

map({ "n", "x" }, "<leader>yf", function()
	copy_path(false)
end, { desc = "Copy relative path with line" })
map({ "n", "x" }, "<leader>yp", function()
	copy_path(true)
end, { desc = "Copy absolute path with line" })
map("x", "<leader>cc", copy_code_block, { desc = "Copy selection as markdown block" })
