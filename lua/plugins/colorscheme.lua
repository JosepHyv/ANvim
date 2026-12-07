local state = vim.fn.stdpath("state") .. "/colorscheme"
local default = "catppuccin-mocha"

local function current()
	if vim.fn.filereadable(state) == 1 then
		local name = vim.fn.readfile(state)[1]
		if name and name ~= "" then
			return name
		end
	end
	return default
end

local function persist(name)
	vim.cmd.colorscheme(name)
	vim.fn.writefile({ name }, state)
end

return {
	{ "catppuccin/nvim", name = "catppuccin", lazy = false, priority = 1000 },

	{
		"sainnhe/sonokai",
		lazy = false,
		priority = 1000,
		config = function()
			-- Every theme spec is already on the runtimepath here, so the
			-- persisted one can be applied wherever it comes from.
			vim.cmd.colorscheme(current())
		end,
	},

	{
		"folke/snacks.nvim",
		keys = {
			{
				"<leader>uC",
				function()
					Snacks.picker.colorschemes({
						confirm = function(picker, item)
							picker:close()
							if item then
								picker.preview.state.colorscheme = nil
								vim.schedule(function()
									persist(item.text)
								end)
							end
						end,
					})
				end,
				desc = "Colorschemes",
			},
		},
	},
}
