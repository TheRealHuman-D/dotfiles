return {
	"ray-x/go.nvim",
	dependencies = { "ray-x/guihua.lua", "neovim/nvim-lspconfig" },
	opts = {},
	event = { "CmdlineEnter" },
	ft = { "go", "gomod" },
	build = ':lua require("go.install").update_all_sync()',
	config = function()
		local format_sync_grp = vim.api.nvim_create_augroup("GoFormat", {})
		vim.api.nvim_create_autocmd("BufWritePre", {
			pattern = "*.go",
			callback = function()
				require("go.format").goimports()
			end,
			group = format_sync_grp,
		})
		local go = require("go")
		go.setup({
			lsp_cfg = true,
			lsp_gofumpt = true,
			lsp_on_attach = true,
		})
	end,
}
