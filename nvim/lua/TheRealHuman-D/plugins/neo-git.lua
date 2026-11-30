return {
	{
		"NeogitOrg/neogit",
		lazy = true,
		dependencies = {
			"sindrets/diffview.nvim",
			"m00qek/baleia.nvim",
			"nvim-telescope/telescope.nvim",
		},
		cmd = "Neogit",
		keys = {
			{ "<leader>gs", "<cmd>Neogit<cr>", desc = "Show Neogit UI" },
		},
		cosnfig = function()
			local neo_git = require("neogit")
			neo_git.setup({
				kind = "floating",
				floating = {
					relative = "editor",
					width = 0.8,
					height = 0.7,
					style = "minimal",
					border = "rounded",
				},
			})
		end,
	},
}
