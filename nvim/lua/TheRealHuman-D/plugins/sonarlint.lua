return {
	url = "https://gitlab.com/schrieveslaach/sonarlint.nvim",
	lazy = false,
	config = function()
		local mason_path = vim.fn.stdpath("data") .. "/mason"
		local java_root = vim.fs.root(0, { "pom.xml", "mvnw", "build.gradle", "gradlew" }) or vim.fs.root(0, { ".git" })
		require("sonarlint").setup({
			server = {
				cmd = {
					"sonarlint-language-server",
					"-stdio",
					"-analyzers",
					mason_path .. "/share/sonarlint-analyzers/sonarjava.jar",
				},
				root_dir = java_root,
				settings = {
					sonarlint = {
						rules = {
							["java:S125"] = { level = "off" },
							["java:S106"] = { level = "off" },
							["java:S1135"] = { level = "off" },
						},
					},
				},
			},
			filetypes = {
				"java",
			},
		})
	end,
}
