return {
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function()
			require("nvim-autopairs").setup({
				check_ts = true,
				ts_config = {
					lua = { "string" },
					javascript = { "template_string" },
					typescript = { "template_string" },
					javascriptreact = { "template_string" },
					typescriptreact = { "template_string" },
					java = false,
				},
			})
			local npairs = require("nvim-autopairs")
			local Rule = require("nvim-autopairs.rule")
			local ts_conds = require("nvim-autopairs.ts-conds")
			npairs.add_rules({
				Rule("%", "%", "lua"):with_pair(ts_conds.is_ts_node({ "string", "comment" })),
				Rule("$", "$", "lua"):with_pair(ts_conds.is_not_ts_node({ "function" })),
				Rule("!--", "--", "xml"):with_pair(ts_conds.is_not_ts_node({ "comment" })),
				Rule("<?", "?>", "xml"):with_pair(ts_conds.is_ts_node({ "string" })),
				Rule("/*", "*/", "go"):with_pair(ts_conds.is_not_ts_node({ "comment" })),
				Rule("/*", "*/", "java"):with_pair(ts_conds.is_not_ts_node({ "comment" })),
				Rule("/*", "*/", "c"):with_pair(ts_conds.is_not_ts_node({ "comment" })),
				Rule("/*", "*/", "c++"):with_pair(ts_conds.is_not_ts_node({ "comment" })),
				Rule("/*", "*/", "javascript"):with_pair(ts_conds.is_not_ts_node({ "comment" })),
				Rule("/*", "*/", "javascriptreact"):with_pair(ts_conds.is_not_ts_node({ "comment" })),
				Rule("/*", "*/", "typescript"):with_pair(ts_conds.is_not_ts_node({ "comment" })),
				Rule("/*", "*/", "typescriptreact"):with_pair(ts_conds.is_not_ts_node({ "comment" })),
				Rule("/*", "*/", { "css", "scss", "less" }),
			})
		end,
	},
}
