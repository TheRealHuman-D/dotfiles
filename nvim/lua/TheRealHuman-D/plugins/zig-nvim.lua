return {
	url = "https://codeberg.org/ziglang/zig.vim",
	filetypes = { "zig", "zon" },
	lazy = false,
	config = function()
		vim.g.zig_fmt_parse_errors = 0
		vim.g.zig_fmt_autosave = 0
	end,
}
