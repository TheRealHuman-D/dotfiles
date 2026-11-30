return {
	{
		"catgoose/nvim-colorizer.lua",
		event = "BufReadPre",
		opts = {
			filetypes = {
				"css",
				"scss",
				"sass",
				"less",
				"html",
				"javascriptreact",
				"typescriptreact",
				"lua",
				"json",
				"jsonc",
				"mdx",
			},
			options = {
				parsers = {
					css = true,
					tailwind = {
						enable = true,
						lsp = true,
					},
				},
				display = {
					mode = "virtual",
				},
			},
		},
	},
	{
		"brenoprata10/nvim-highlight-colors",
		event = "VeryLazy",
		opts = {
			render = "virtual",
			enable_tailwind = true,
		},
		config = function()
			require("nvim-highlight-colors").setup({
				exclude_buffer = function()
					return true
				end,
			})
		end,
	},
}
