return {
	"nvim-tree/nvim-web-devicons",
	config = function()
		require("nvim-web-devicons").setup({
			override = {
				zsh = {
					icon = " ",
					color = "#428850",
					cterm_color = "65",
					name = "Zsh",
				},
			},
			color_icons = true,
			default = true,
			strict = true,
			variant = "light|dark",
			blend = 0,
			override_by_filename = {
				[".gitignore"] = {
					icon = " ",
					color = "#f1502f",
					name = "Gitignore",
				},
				["pom.xml"] = {
					icon = "",
					color = "#C71A36",
					cterm_color = "161",
					name = "Maven",
				},
				["mvnw"] = {
					icon = " ",
					color = "",
					cterm_color = "161",
					name = "MavenWrapper",
				},
				["mvnw.cmd"] = {
					icon = " ",
					color = "",
					cterm_color = "161",
					name = "MavenWrapperCmd",
				},
				[".classpath"] = {
					icon = " ",
					color = "#6254C8",
					cterm_color = "62",
					name = "EclipseClasspath",
				},
				[".factorypath"] = {
					icon = " ",
					color = "#6254C8",
					cterm_color = "62",
					name = "EclipseFactoryPath",
				},
				[".project"] = {
					icon = " ",
					color = "#6254C8",
					cterm_color = "62",
					name = "EclipseProject",
				},
			},
			override_by_extension = {
				["oil"] = {
					icon = " ",
					color = "#6d8086",
					cterm_color = "111",
					name = "Oil",
				},
				["fxml"] = {
					icon = "󰗀 ",
					color = "#f1aa2f",
					cterm_color = "111",
					name = "FXML",
				},
				["log"] = {
					icon = " ",
					color = "#81e043",
					name = "Log",
				},
				["css"] = {
					icon = " ",
					name = "Css",
					color = "#61afef",
				},
				["class"] = {
					icon = " ",
					color = "#cccdcc",
					cterm_color = "167",
					name = "Class",
				},
			},
			override_by_operating_system = {
				["apple"] = {
					icon = " ",
					color = "#A2AAAD",
					cterm_color = "248",
					name = "Apple",
				},
			},
		})
	end,
}
