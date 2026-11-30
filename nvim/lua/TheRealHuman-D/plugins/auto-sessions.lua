return {
	"rmagatti/auto-session",
	config = function()
		local auto_session = require("auto-session")
		auto_session.setup({
			auto_restore_enabled = false,
			suppressed_dir = { "~/", "~/Dev", "~/Downloads" },
			log_level = "error",
		})
		vim.keymap.set("n", "<leader>wr", "<cmd>AutoSession restore<CR>", { desc = "Restore Session" })
		vim.keymap.set("n", "<leader>ws", "<cmd>AutoSession save<CR>", { desc = "Save Session" })
	end,
}
