return {
	"stevearc/conform.nvim",
	config = function()
		require("conform").setup({
			formatters_by_ft = {
				kdl = { "kdlfmt" },
				go = { "goimports", "gofmt" },
				javascript = { "prettierd", "prettier", stop_after_first = true },
				javascriptreact = { "prettierd", "prettier", stop_after_first = true },
				typescript = { "prettierd", "prettier", stop_after_first = true },
				typescriptreact = { "prettierd", "prettier", stop_after_first = true },
				css = { "prettierd", "prettier", stop_after_first = true },
				html = { "prettierd", "prettier", stop_after_first = true },
				json = { "prettierd", "prettier", stop_after_first = true },
				rust = { "rustfmt", lsp_format = "fallback" },
				zig = { lsp_format = "fallback" },
				zon = { lsp_format = "fallback" },
				proto = { "buf" },
				c = { "clang-format" },
				cpp = { "clang-format" },
			},
			formatters = {
				sqlfluff = {
					command = "sqlfluff",
					args = { "format", "--dialect", "postgres", "-" },
					stdin = true,
				},
				["clang-format"] = {
					prepend_args = { "--style=file:" .. vim.fn.expand("~/.config/clang-format/.clang-format") },
				},
			},
			vim.keymap.set("n", "<leader>cf", function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end, { desc = "Code Format" }),
		})
	end,
}
