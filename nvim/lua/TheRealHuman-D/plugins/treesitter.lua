return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	branch = "main",
	build = ":TSUpdate",
	dependencies = {
		"nvim-treesitter/nvim-treesitter-context",
	},
	config = function()
		require("nvim-treesitter").setup({
			install_dir = vim.fn.stdpath("data") .. "/site",
		})
		require("nvim-treesitter")
			.install({
				"c",
				"css",
				"cpp",
				"csv",
				"ecma",
				"rust",
				"properties",
				"zsh",
				"zig",
				"vim",
				"vimdoc",
				"xml",
				"yaml",
				"javascript",
				"typescript",
				"jsx",
				"tsx",
				"http",
				"json",
				"json5",
				"jsonnet",
				"java",
				"javadoc",
				"html",
				"dockerfile",
				"html_tags",
				"bash",
				"proto",
				"python",
				"git_config",
				"git_rebase",
				"gitcommit",
				"toml",
				"gitignore",
				"go",
				"gomod",
				"goctl",
				"gosum",
				"gowork",
				"graphql",
				"lua",
				"luadoc",
				"markdown",
				"markdown_inline",
				"c_sharp",
				"sql",
				"comment",
				"xresources",
				"ssh_config",
				"nix",
				"nginx",
				"cmake",
				"mermaid",
			})
			:wait(300000)
		local max_filesize = 100 * 1024
		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"bash",
				"c",
				"css",
				"cpp",
				"csv",
				"cmake",
				"comment",
				"c_sharp",
				"dockerfile",
				"ecma",
				"go",
				"gomod",
				"goctl",
				"gosum",
				"gowork",
				"graphql",
				"git_config",
				"git_rebase",
				"gitcommit",
				"gitignore",
				"html",
				"html_tags",
				"http",
				"javascriptreact",
				"java",
				"javadoc",
				"json",
				"javascript",
				"lua",
				"luadoc",
				"markdown",
				"markdown_inline",
				"mermaid",
				"nix",
				"nginx",
				"python",
				"proto",
				"properties",
				"rust",
				"sql",
				"ssh_config",
				"toml",
				"typescriptreact",
				"typescript",
				"vim",
				"vimdoc",
				"xml",
				"xresources",
				"yaml",
				"zsh",
				"zig",
			},
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if not lang then
					return
				end
				local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(args.buf))
				if ok and stats and stats.size > max_filesize then
					vim.notify(
						"File larger than 100KB, treesitter disabled",
						vim.log.levels.WARN,
						{ title = "Treesitter" }
					)
					return
				end
				vim.treesitter.start(args.buf, lang)
				if vim.treesitter.query.get(lang, "indents") then
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
				if vim.treesitter.query.get(lang, "folds") then
					vim.wo[0][0].foldmethod = "expr"
					vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
				end
			end,
		})
		require("treesitter-context").setup({
			enable = true,
			multiwindow = false,
			max_lines = 5,
			min_window_height = 0,
			line_numbers = true,
			multiline_threshold = 20,
			trim_scope = "outer",
			mode = "cursor",
			zindex = 20,
			on_attach = nil,
			separator = nil,
		})
	end,
}
