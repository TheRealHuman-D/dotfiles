return {
	"rachartier/tiny-cmdline.nvim",
	version = false,
	config = function()
		vim.o.cmdheight = 0
		require("tiny-cmdline").setup({
			width = {
				min = 40,
				max = 60,
				value = "60%",
			},
			native_types = { "/", "?", "@"},
			menu_col_offset = 2,
			on_reposition = require("tiny-cmdline").adapters.blink,
		})
	end,
}
