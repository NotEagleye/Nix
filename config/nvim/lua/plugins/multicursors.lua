local multic = require("multicursor-nvim")
multic.setup()

multic.addKeymapLayer(function(layerSet)
	layerSet("n", "<Esc>", function()
		if not multic.cursorsEnabled() then
			multic.enableCursors()
		else
			multic.clearCursors()
		end
	end)
end)
