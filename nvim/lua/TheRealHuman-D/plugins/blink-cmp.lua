return {
	{
		"saghen/blink.cmp",
		dependencies = {
			"rafamadriz/friendly-snippets",
			"brenoprata10/nvim-highlight-colors",
			"onsails/lspkind.nvim",
		},
		lazy = false,
		version = "1.*",
		config = function()
			local lspkind = require("lspkind")
			local highlight_colors = require("nvim-highlight-colors")
			local function get_color_item(ctx)
				if ctx.item.source_name ~= "LSP" then
					return nil
				end
				local doc = ctx.item.documentation
				if type(doc) == "table" then
					doc = doc.value
				end
				if type(doc) ~= "string" then
					return nil
				end
				return highlight_colors.format(doc, { kind = ctx.kind })
			end
			local blink = require("blink.cmp")
			blink.setup({
				keymap = {
					preset = "default",
					["<C-p>"] = { "select_prev", "fallback_to_mappings" },
					["<C-n>"] = { "select_next", "fallback_to_mappings" },
					["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
					["<C-y>"] = { "select_and_accept", "fallback" },
					["<C-e>"] = { "hide", "fallback" },
					["<C-b>"] = { "scroll_documentation_up", "fallback" },
					["<C-f>"] = { "scroll_documentation_down", "fallback" },
					["<C-k>"] = { "show_signature", "hide_signature", "fallback" },
					["<Tab>"] = { "fallback" },
					["<S-Tab>"] = { "fallback" },
				},
				appearance = {
					nerd_font_variant = "mono",
					kind_icons = lspkind.symbol_map,
				},
				sources = {
					default = { "lsp", "path", "snippets", "buffer" },
					providers = {
						lsp = {
							fallbacks = { "buffer" },
							score_offset = 0,
						},
						path = {
							score_offset = 3,
							opts = {
								trailing_slash = true,
								label_trailing_slash = true,
								get_cwd = function(context)
									return vim.fn.expand(("#%d:p:h"):format(context.bufnr))
								end,
								show_hidden_files_by_default = false,
							},
						},
						buffer = {
							score_offset = -3,
							opts = {
								get_bufnrs = function()
									return vim.tbl_filter(function(bufnr)
										return vim.bo[bufnr].buftype == ""
									end, vim.api.nvim_list_bufs())
								end,
							},
						},
						snippets = {
							score_offset = -1,
						},
					},
				},
				fuzzy = {
					implementation = "prefer_rust_with_warning",
					sorts = { "score", "sort_text", "label" },
				},
				completion = {
					keyword = { range = "prefix" },
					trigger = {
						show_on_keyword = true,
						show_on_trigger_character = true,
						show_on_insert_on_trigger_character = true,
					},
					list = {
						selection = {
							preselect = true,
							auto_insert = false,
						},
					},
					accept = {
						auto_brackets = { enabled = true },
					},
					menu = {
						auto_show = true,
						border = "rounded",
						winblend = 0,
						draw = {
							gap = 1,
							padding = 1,
							cursorline_priority = 10000,
							columns = {
								{ "label", "label_description", gap = 1 },
								{ "kind_icon", "kind", gap = 1 },
							},
							treesitter = { "lsp" },
							components = {
								kind_icon = {
									text = function(ctx)
										local icon = ctx.kind_icon
										local color_item = get_color_item(ctx)
										if color_item and color_item.abbr ~= "" then
											icon = color_item.abbr
										end
										return icon .. ctx.icon_gap
									end,
									highlight = function(ctx)
										local highlight = "BlinkCmpKind" .. ctx.kind
										local color_item = get_color_item(ctx)
										if color_item and color_item.abbr_hl_group then
											highlight = color_item.abbr_hl_group
										end
										return highlight
									end,
								},
							},
						},
					},
					documentation = {
						auto_show = false,
						auto_show_delay_ms = 200,
						window = { border = "rounded", max_width = 60 },
						treesitter_highlighting = true,
					},
					ghost_text = {
						enabled = false,
					},
				},
				signature = {
					enabled = true,
					trigger = {
						enabled = false,
					},
					window = {
						border = "rounded",
						show_documentation = true,
					},
				},
				snippets = {
					preset = "default",
				},
				cmdline = {
					enabled = true,
					keymap = { preset = "inherit" },
					completion = {
						menu = { auto_show = true },
						list = { selection = { preselect = false, auto_insert = true } },
					},
				},
			})
		end,
	},
}
