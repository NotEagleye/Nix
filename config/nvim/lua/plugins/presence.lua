if not (nixCats and nixCats("discord")) then
	return
end

local ok, cord = pcall(require, "cord")
if not ok then
	return
end

cord.setup({
	editor = {
		tooltip = "Neovim",
	},
	display = {
		theme = "catppuccin",
		swap_fields = false,
	},
	text = {
		workspace = "In Neovim",
		editing = "Editing a buffer",
		viewing = "Viewing a buffer",
		file_browser = "Browsing files",
		plugin_manager = "Managing plugins",
		lsp = "In Neovim",
		docs = "Reading docs",
		vcs = "In Neovim",
		notes = "Taking notes",
		debug = "Debugging",
		test = "Running tests",
		diagnostics = "Fixing diagnostics",
		games = "In Neovim",
		terminal = "Using terminal",
		dashboard = "Home",
	},
})
