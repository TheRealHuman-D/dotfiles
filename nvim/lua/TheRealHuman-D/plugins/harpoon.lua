return {
	"ThePrimeagen/harpoon",
	config = function()
		local mark = require("harpoon.mark")
		local ui = require("harpoon.ui")
		require("harpoon").setup({
			menu = {
				width = vim.api.nvim_win_get_width(0) - 50,
			},
			global_settings = {
				save_on_toggle = false,
				save_on_change = true,
				enter_on_sendcmd = false,
				tmux_autoclose_windows = false,
				excluded_filetypes = { "harpoon" },
				mark_branch = false,
				tabline = false,
				tabline_prefix = "   ",
				tabline_suffix = "   ",
			},
		})
		-- Set UI
		vim.cmd("highlight! HarpoonInactive guibg=NONE guifg=#63698c")
		vim.cmd("highlight! HarpoonActive guibg=NONE guifg=white")
		vim.cmd("highlight! HarpoonNumberActive guibg=NONE guifg=#7aa2f7")
		vim.cmd("highlight! HarpoonNumberInactive guibg=NONE guifg=#7aa2f7")
		vim.cmd("highlight! TabLineFill guibg=NONE guifg=white")
		-- Set keymap
		vim.keymap.set("n", "<leader>a", mark.add_file)
		vim.keymap.set("n", "<C-e>", ui.toggle_quick_menu)
        -- Jump to buffer 1
		vim.keymap.set("n", "<C-n>", function()
			ui.nav_file(1)
		end)
        -- Jump to buffer 2
		vim.keymap.set("n", "<C-f>", function()
			ui.nav_file(2)
		end)
	end,
}
