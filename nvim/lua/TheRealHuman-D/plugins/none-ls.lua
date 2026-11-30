return {
	"nvimtools/none-ls.nvim",
	dependencies = {
		"nvimtools/none-ls-extras.nvim",
	},
	config = function()
		local null_ls = require("null-ls")
		null_ls.setup({
			sources = {
				null_ls.builtins.formatting.stylua,
				null_ls.builtins.completion.spell,
				null_ls.builtins.diagnostics.checkmake,
				null_ls.builtins.diagnostics.cmake_lint,
				null_ls.builtins.diagnostics.dotenv_linter,
				null_ls.builtins.diagnostics.mypy,
				null_ls.builtins.formatting.isort,
				null_ls.builtins.diagnostics.ansiblelint,
				null_ls.builtins.diagnostics.golangci_lint,
				null_ls.builtins.diagnostics.staticcheck,
				null_ls.builtins.diagnostics.yamllint.with({
					extra_args = {
						"-d",
						"{ extends: default, rules: {line-length: {max: 120}, document-start: disable, braces: {min-spaces-inside: 0, max-spaces-inside: 1}}}",
					},
				}),
				null_ls.builtins.diagnostics.zsh,
				null_ls.builtins.formatting.clang_format.with({
					filetypes = { "c", "cpp", "cs", "objc", "proto" },
					extra_args = { "--style=file:" .. vim.fn.expand("~/.config/clang-format/.clang-format") },
				}),
				null_ls.builtins.formatting.gofmt,
				null_ls.builtins.formatting.gofumpt,
				null_ls.builtins.formatting.goimports,
				null_ls.builtins.formatting.goimports_reviser,
				null_ls.builtins.formatting.golines,
				null_ls.builtins.formatting.prettierd.with({
					filetypes = { "css", "scss", "html", "js", "ts", "javascriptreact", "typescriptreact" },
				}),
				null_ls.builtins.formatting.yamlfmt,
			},
		})
	end,
}
