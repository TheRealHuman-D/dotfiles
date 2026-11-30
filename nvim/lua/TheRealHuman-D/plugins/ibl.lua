return {
	"lukas-reineke/indent-blankline.nvim",
	main = "ibl",
	opts = {},
	config = function()
		local indent_blankline = require("ibl")
		indent_blankline.setup({
			scope = {
				enabled = true,
				show_start = true,
				show_end = true,
				include = {
					node_type = {
						["*"] = {
							"jsx_element",
							"jsx_self_closing_element",
							"parenthesized_expression",
							"return_statement",
						},
					},
				},
			},
		})
	end,
}
