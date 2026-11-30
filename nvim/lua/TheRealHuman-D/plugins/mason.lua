return {
	"mason-org/mason.nvim",
	lazy = false,
	dependencies = {
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		"b0o/schemastore.nvim",
	},
	config = function()
		local mason = require("mason")
		local mason_tool_installer = require("mason-tool-installer")
		mason.setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
				backdrop = 90,
				border = "rounded",
				width = 0.8,
				height = 0.85,
			},
			log_level = vim.log.levels.DEBUG,
		})
		mason_tool_installer.setup({
			ensure_installed = {
				"stylua",
				"clangd",
			},
		})
		vim.keymap.set({"n", "v"}, "<leader>ms", vim.cmd.Mason)
	end,
}
