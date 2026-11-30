return {
	"brianhuster/live-preview.nvim",
	dependencies = {
		"nvim-telescope/telescope.nvim",
	},
	config = function()
		local live_preview = require("livepreview.config")
		live_preview.set()
	end,
}
