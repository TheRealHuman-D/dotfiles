return {
	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			"andrew-george/telescope-themes",
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			require("telescope").load_extension("fzf")
			require("telescope").load_extension("themes")
			local telescope = require("telescope")
			local builtin = require("telescope.builtin")
			telescope.setup({
				defaults = {
					path_display = { "smart" },
					extensions = {
						themes = {
							enable_previewer = true,
							enable_live_preview = true,
							persist = {
								enabled = true,
								path = vim.fn.stdpath("config") .. "/lua/TheContributorVN/plugins/colorscheme.lua",
							},
						},
					},
				},
			})
			vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope Find Files" })
			vim.keymap.set("n", "<leader>fg", function()
				local status = pcall(builtin.git_files)
				if not status then
					builtin.find_files()
				end
			end, { desc = "Telescope Find Git Files" })
			vim.keymap.set("n", "<leader>fw", function()
				builtin.grep_string({ search = vim.fn.input("Grep > ") })
			end, { desc = "Telescope Find Project By Word" })
			vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope Find Buffers" })
			vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope Find Help Tags" })
			vim.keymap.set("n", "<leader>fo", builtin.oldfiles, { desc = "Telescope Find Old Files" })
			vim.keymap.set("n", "<leader>fts", builtin.treesitter, { desc = "Telescope Find Treesitter" })
		end,
	},
	--[[ {
		"nvim-telescope/telescope-ui-select.nvim",
		config = function()
			require("telescope").setup({
				extensions = {
					["ui-select"] = require("telescope.themes").get_dropdown(),
				},
			})
			require("telescope").load_extension("ui-select")
		end,
	}, ]]
}
