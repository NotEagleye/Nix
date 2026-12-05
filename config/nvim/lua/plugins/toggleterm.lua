local toggleterm = require("toggleterm")

toggleterm.setup({
	shell = "zsh",
	size = function(term)
		if term.direction == "horizontal" then
			return 15
		elseif term.direction == "vertical" then
			return math.floor(vim.o.columns * 0.4)
		end
	end,
	open_mapping = [[<C-\>]],
	direction = "horizontal",
	start_in_insert = true,
	insert_mappings = true,
	terminal_mappings = true,
	persist_size = true,
	persist_mode = true,
	close_on_exit = true,
	float_opts = {
		border = "curved",
		winblend = 0,
	},
})
