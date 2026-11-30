return {
	"ibhagwan/fzf-lua",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {},
	config = function()
		require("fzf-lua").setup({
			lsp = {
				code_actions = {
					previewer = "codeaction_native",
				},
			},
			winopts = {
				preview = {
					layout = "vertical",
					vertical = "down:60%",
					wrap = true,
				},
			},
		})
		require("fzf-lua").register_ui_select()
	end,
}
