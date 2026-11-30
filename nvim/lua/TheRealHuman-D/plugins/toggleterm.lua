return {
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		config = function()
			local toggleterm = require("toggleterm")
			toggleterm.setup({
				direction = "float",
				open_mapping = [[<C-t>]],
				start_in_insert = true,
				persist_mode = true,
				persist_size = true,
				shade_terminals = true,
				float_opts = {
					border = "rounded",
					width = 130,
					height = 34,
					row = 5,
					col = 25,
					winblend = 0,
					zindex = 50,
					title_pos = "center",
				},
			})
		end,
	},
}
