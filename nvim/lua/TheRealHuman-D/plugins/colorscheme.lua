return {
	{
		"bluz71/vim-moonfly-colors",
		name = "moonfly",
		lazy = false,
		config = function()
			vim.g.moonflyVirtualTextColor = true
			vim.g.moonflyTransparent = true
			vim.g.moonflyTerminalColors = true
			vim.g.moonflyNormalFloat = true
			vim.g.moonflyNormalPmenu = true
			local custom_highlight = vim.api.nvim_create_augroup("CustomHighlight", {})
			vim.api.nvim_create_autocmd("ColorScheme", {
				pattern = "moonfly",
				callback = function()
					vim.api.nvim_set_hl(0, "CursorLine", { bg = "#323438" })
					vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#ffee8a", bold = true })
				end,
				group = custom_highlight,
			})
		end,
	},
	{
		"loctvl842/monokai-pro.nvim",
		lazy = false,
		config = function()
			require("monokai-pro").setup({
				transparent_background = true,
				terminal_colors = true,
				devicons = true,
				styles = {
					comment = { italic = true },
					keyword = { italic = true },
					type = { italic = true },
					storageclass = { italic = true },
					structure = { italic = true },
					parameter = { italic = true },
					annotation = { italic = true },
					tag_attribute = { italic = true },
				},
				filter = "classic",
				day_night = {
					enable = true,
					day_filter = "classic",
					night_filter = "pro",
				},
				inc_search = "background",
				background_clear = {
					"toggleterm",
					"telescope",
					"renamer",
					"notify",
				},
				plugins = {
					bufferline = {
						underline_selected = false,
						underline_visible = false,
						underline_fill = false,
						bold = true,
					},
					indent_blankline = {
						context_highlight = "pro",
						context_start_underline = true,
					},
				},
				override = function(scheme)
					return {
						Cursor = { reverse = true },
						CursorLine = { bg = "#323438" },
						CursorLineNr = { fg = "#ffee8a" },
						lCursor = { reverse = true },
						NormalFloat = { bg = "NONE" },
						NormalPMenu = { bg = "NONE" },
						BlinkCmpMenu = { bg = "NONE" },
						BlinkCmpMenuBorder = { fg = scheme.base.dimmed3, bg = "NONE" },
						BlinkCmpDoc = { bg = "NONE" },
						BlinkCmpDocBorder = { fg = scheme.base.dimmed4, bg = "NONE" },
						BlinkCmpDocSeparator = { fg = scheme.base.dimmed4, bg = "NONE" },
						BlinkCmpSignatureHelp = { bg = "NONE" },
						BlinkCmpSignatureHelpBorder = { fg = scheme.base.dimmed4, bg = "NONE" },
						MasonNormal = { bg = "NONE", fg = scheme.base.dimmed4 },
						LazyNormal = { bg = "NONE", fg = scheme.base.dimmed4 },
						OilDir = { bg = "NONE", fg = scheme.base.dimmed1 },
						TelescopeSelection = { bg = scheme.base.dimmed4, bold = true },
						TelescopeSelectionCaret = { fg = scheme.base.yellow, bg = scheme.base.dimmed4 },
						TelescopeMultiSelection = { fg = scheme.base.magenta, bg = scheme.base.dimmed5 },
						TelescopeMatching = { fg = scheme.base.yellow, bold = true },
						TreesitterContext = { bg = scheme.base.dimmed5 },
						TreesitterContextLineNumber = { fg = scheme.base.yellow, bg = "NONE" },
						TreesitterContextSeparator = { fg = scheme.base.dimmed3, bg = "NONE" },
						TreesitterContextBottom = { underline = true, sp = scheme.base.dimmed3, bg = "NONE" },
						VirtColumn = { fg = scheme.base.dimmed4 },
						ColorColumn = { bg = "NONE", fg = scheme.base.dimmed1 },
						WinSeparator = { fg = scheme.base.dimmed2, bg = "NONE", bold = true },
						IblScope = { underline = false },
						IblIndent = { fg = scheme.base.dimmed4 },
						LspInlayHint = {
							fg = scheme.base.dimmed1,
							bg = "NONE",
							italic = true,
						},
						IndentBlanklineChar = { fg = scheme.base.dimmed4 },
					}
				end,
			})
		end,
	},
}
