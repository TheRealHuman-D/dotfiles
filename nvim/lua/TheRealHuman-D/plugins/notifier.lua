return {
	"rcarriga/nvim-notify",
	lazy = false,
	priority = 1000,
	opts = {
		stages = "fade_in_slide_out",
		timeout = 2500,
		render = "wrapped-default",
		background_colour = "#0a0907",
		icons = {
			ERROR = " ",
			WARN = " ",
			INFO = "󰋽 ",
			DEBUG = " ",
			TRACE = "󰛐 ",
		},
		max_width = function()
			return math.floor(vim.o.columns * 0.4)
		end,
		max_height = function()
			return math.floor(vim.o.lines * 0.7)
		end,
		fps = 60,
		minimum_width = 60,
		top_down = true,
	},
	config = function(_, opts)
		local notify = require("notify")
		notify.setup(opts)
		vim.notify = notify
		vim.keymap.set("n", "<leader>un", function()
			notify.dismiss({ silent = true, pending = true })
		end, { desc = "Dismiss all Notifications" })
	end,
}
