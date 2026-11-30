return {
	{
		"elmcgill/springboot-nvim",
		dependencies = {
			"neovim/nvim-lspconfig",
			"mfussenegger/nvim-jdtls",
		},
		config = function()
			local springboot_nvim = require("springboot-nvim")
			springboot_nvim.setup({
				on_compile_result = nil,
			})
			vim.keymap.set("n", "<leader>Jr", springboot_nvim.boot_run, { desc = "Spring Boot Run Project" })
			vim.keymap.set("n", "<leader>Jc", springboot_nvim.generate_class, { desc = "Java Create Class" })
			vim.keymap.set("n", "<leader>Ji", springboot_nvim.generate_interface, { desc = "Java Create Interface" })
			vim.keymap.set("n", "<leader>Je", springboot_nvim.generate_enum, { desc = "Java Create Enum" })
			vim.keymap.set("n", "<leader>sb", function()
				vim.cmd("SpringBootNewProject")
			end, { desc = "Spring Boot New Project" })
		end,
	},
	{
		"JavaHello/spring-boot.nvim",
		lazy = false,
		ft = { "java", "yaml", "jproperties", "mvnw", "xml" },
		dependencies = {
			"mfussenegger/nvim-jdtls",
			"ibhagwan/fzf-lua",
		},
		opts = {
			project_filter = function(root_dir)
				return require("spring_boot.util").has_spring_boot_dependency(root_dir)
			end,
		},
	},
}
