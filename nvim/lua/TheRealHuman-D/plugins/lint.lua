return {
	"mfussenegger/nvim-lint",
	config = function()
		local lint = require("lint")
		local lint_group = vim.api.nvim_create_augroup("lint-group", { clear = true })
		local eslint = lint.linters.eslint_d
		lint.linters_by_ft = {
			typescript = { "eslint_d" },
			javascript = { "eslint_d" },
			javascriptreact = { "eslint_d" },
			typescriptreact = { "eslint_d" },
			html = { "htmlhint" },
			python = { "ruff" },
			sql = { "sqlfluff" },
			proto = { "buf_lint" },
		}
		eslint.args = {
			"--no-warn-ignored",
			"--format",
			"json",
			"--stdin",
			"--stdin-filename",
			function()
				return vim.api.nvim_buf_get_name(0)
			end,
		}
		vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
			group = lint_group,
			callback = function()
				lint.try_lint()
			end,
		})
		vim.keymap.set("n", "<leader>lt", function()
			lint.try_lint()
		end, { desc = "Show Lint" })
	end,
}
