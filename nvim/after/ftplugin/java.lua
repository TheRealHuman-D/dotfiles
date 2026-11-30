local M = {}
-- Setup Bundles
local function get_bundles()
	local mason_path = vim.fn.stdpath("data") .. "/mason/packages"
	local java_debug_path = mason_path .. "/java-debug-adapter"
	local bundles = {
		vim.fn.glob(java_debug_path .. "/extension/server/com.microsoft.java.debug.plugin-*.jar", 1),
	}
	local java_test_jars = vim.split(vim.fn.glob(mason_path .. "/packages/java-test/extension/server/*.jar"), "\n")
	vim.list_extend(
		bundles,
		vim.tbl_filter(function(p)
			return p ~= ""
				and not vim.endswith(p, "com.microsoft.java.test.runner-jar-with-dependencies.jar")
				and not vim.endswith(p, "jacocoagent.jar")
		end, java_test_jars)
	)
	vim.list_extend(bundles, vim.split(vim.fn.glob(mason_path .. "/vscode-java-decompiler/server/*.jar"), "\n"))
	vim.list_extend(bundles, require("spring_boot").java_extensions())
	return bundles
end

-- Setup keymap
local function setup_keymap(bufnr)
	local buf_cmd = vim.api.nvim_buf_create_user_command

	buf_cmd(bufnr, "JdtCompile", function(args)
		require("jdtls").compile(args.args)
	end, {
		nargs = "?",
		complete = "custom,v:lua.require'jdtls'._complete_compile",
		desc = "Compile Java project",
	})

	buf_cmd(bufnr, "JdtUpdateConfig", function()
		require("jdtls").update_project_config(bufnr)
	end, { desc = "Update jdtls project config" })

	buf_cmd(bufnr, "JdtBytecode", function()
		require("jdtls").javap()
	end, { desc = "Decompile bytecode (fernflower)" })

	buf_cmd(bufnr, "JdtJshell", function()
		require("jdtls").jshell()
	end, { desc = "Open Java REPL shell" })

	-- Keymap definitions
	-- { mode, lhs, action_fn, desc }
	local maps = {
		-- Code Actions
		{
			"n",
			"<leader>Jo",
			function()
				require("jdtls").organize_imports()
			end,
			"[J]ava [O]rganize Imports",
		},

		{
			"n",
			"<leader>Jv",
			function()
				require("jdtls").extract_variable()
			end,
			"[J]ava Extract [V]ariable",
		},
		{
			"v",
			"<leader>Jv",
			function()
				require("jdtls").extract_variable(true)
			end,
			"Java Extract Variable",
		},

		{
			"n",
			"<leader>JC",
			function()
				require("jdtls").extract_constant()
			end,
			"Java Extract Constant",
		},
		{
			"v",
			"<leader>JC",
			function()
				require("jdtls").extract_constant(true)
			end,
			"Java Extract Constant",
		},

		-- Tests
		{
			"n",
			"<leader>Jt",
			function()
				require("jdtls").test_nearest_method()
			end,
			"Java Test Method",
		},
		{
			"v",
			"<leader>Jt",
			function()
				require("jdtls").test_nearest_method(true)
			end,
			"Java Test Method",
		},
		{
			"n",
			"<leader>JT",
			function()
				require("jdtls").test_class()
			end,
			"Java Test Class",
		},
		-- Config
		{
			"n",
			"<leader>Ju",
			function()
				require("jdtls").update_project_config()
			end,
			"Java Config Update",
		},
		{
			"n",
			"<leader>Jb",
			function()
				require("jdtls").compile("full")
			end,
			"Java Full Rebuild",
		},
	}

	for _, map in ipairs(maps) do
		local mode, lhs, rhs, desc = map[1], map[2], map[3], map[4]
		vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
	end
end

M.setup = function()
	local jdtls = require("jdtls")
	local jdtls_setup = require("jdtls.setup")
	local root_dir = jdtls_setup.find_root({
		"mvnw",
		"gradlew",
		"pom.xml",
		"git",
		"build.gradle",
		"build.gradle.kts",
	})
	local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
	local workspace_dir = vim.fn.stdpath("data") .. "/java-workspace/" .. project_name
	local mason_registry = require("mason-registry")
	local jdtls_pkg = mason_registry.get_package("jdtls")
	local jdtls_path = jdtls_pkg:get_install_path()

	local os_config
	if vim.fn.has("mac") == 1 then
		os_config = "mac"
	elseif vim.fn.has("unix") == 1 then
		os_config = "linux"
	else
		os_config = "win"
	end

	local java_home = os.getenv("JAVA_HOME")
		or vim.fn.trim(vim.fn.system("dirname $(dirname $(readlink -f $(which java)))"))
	local lombok_jar = jdtls_path .. "/lombok.jar"
	local extendedClientCapabilities = jdtls.extendedClientCapabilities
	extendedClientCapabilities.resolveAdditionalTextEditsSupport = true
	local config = {
		cmd = {
			java_home .. "/bin/java",
			"-Declipse.application=org.eclipse.jdt.ls.core.id1",
			"-Dosgi.bundles.defaultStartLevel=4",
			"-Declipse.product=org.eclipse.jdt.ls.core.product",
			"-Dlog.protocol=true",
			"-Dlog.level=ALL",
			"-Xmx4G",
			"-Xms1G",
			"-XX:+UseParallelGC",
			"-XX:GCTimeRatio=4",
			"-XX:AdaptiveSizePolicyWeight=90",
			"-Dsun.zip.disableMemoryMapping=true",
			"-javaagent:" .. lombok_jar,
			"--add-modules=ALL-SYSTEM",
			"--add-opens",
			"java.base/java.util=ALL-UNNAMED",
			"--add-opens",
			"java.base/java.lang=ALL-UNNAMED",
			"-jar",
			vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar"),
			"-configuration",
			jdtls_path .. "/config_" .. os_config,
			"-data",
			workspace_dir,
		},
		root_dir = root_dir,
		settings = {
			java = {
				home = java_home,
				configuration = {
					updateBuildConfiguration = "automatic",
					checkProjectSettingsExclusions = false,
					detectJdksAtStart = true,
					runtimes = {
						{
							name = "JavaSE-25",
							path = "/home/TheContributorVN/.sdkman/candidates/java/current",
							default = true,
						},
						{
							name = "JavaSE-21",
							path = "/home/TheContributorVN/.sdkman/candidates/java/21.0.13.0+10-amzn/",
						},
						{
							name = "JavaSE-17",
							path = "/home/TheContributorVN/.sdkman/candidates/java/17.0.21.0+10-amzn/",
						},
					},
					maven = {
						downloadSources = true,
						updateSnapshots = false,
						notCoveredPluginExecutionSeverity = "warning",
					},
				},
				autobuild = { enabled = true },
				maxConcurrentBuilds = 2,
				eclipse = { downloadSources = true },
				maven = { downloadSources = true },
				errors = {
					incompleteClasspath = { severity = "warning" },
				},
				-- Templates
				templates = {
					newFile = { enabled = true },
				},
				-- Import
				import = {
					maven = { enabled = true, offline = { enabled = false } },
					gradle = {
						enabled = true,
						wrapper = { enabled = true },
						annotationProcessing = { enabled = true },
						offline = { enabled = false },
					},
					exclusions = {
						"**/node_modules/**",
						"**/.metadata/**",
						"**/archetype-resources/**",
						"**/META-INF/maven/**",
					},
					generatesMetadataFilesAtProjectRoot = false,
				},
				-- Completion
				completion = {
					enabled = true,
					engine = "ecj",
					matchCase = "firstLetter",
					postfix = { enabled = true },
					chain = { enabled = false },
					collapseCompletionItems = false,
					guessMethodArguments = "auto",
					importOrder = { "#", "java", "javax", "javafx", "org", "com", "" },
					favoriteStaticMembers = {
						"org.junit.Assert.*",
						"org.junit.Assume.*",
						"org.junit.jupiter.api.Assertions.*",
						"org.junit.jupiter.api.Assumptions.*",
						"org.mockito.Mockito.*",
						"org.mockito.ArgumentMatchers.*",
					},
					filteredTypes = {
						"java.awt.*",
						"io.micrometer.shaded.*",
						"com.sun.*",
						"sun.*",
						"jdk.*",
					},
					lazyResolveTextEdit = { enabled = true },
					maxResults = 15,
				},
				-- Signature help
				signatureHelp = {
					enabled = true,
					description = { enabled = true },
				},
				hover = {
					javadoc = { enabled = true },
				},
				inlayHints = {
					parameterNames = {
						enabled = "none", -- "none" | "literals" | "all"
					},
					parameterTypes = { enabled = true },
					variableTypes = { enabled = false },
					formatParameters = { enabled = false },
				},
				references = {
					includeAccessors = true,
					includeDeclarations = true,
					includeDecompiledSources = true,
				},
				referencesCodeLens = { enabled = true },
				implementationCodeLens = "none",
				format = {
					enabled = true,
					comments = { enabled = false },
					settings = {
						url = vim.fn.expand("~/.config/nvim/java-formatter/eclipse-java-google-style.xml"),
						profile = "GoogleStyle",
					},
					onType = { enabled = true },
				},
				codeGeneration = {
					generateComments = false,
					useBlocks = true,
					addFinalForNewDeclaration = "none",
					insertionLocation = "afterCursor",
					toString = {
						codeStyle = "STRING_BUILDER",
						skipNullValues = false,
						listArrayContents = true,
						limitElements = 0,
					},
					hashCodeEquals = {
						useJava7Objects = false,
						useInstanceof = false,
					},
				},
				contentProvider = {
					preferred = "fernflower",
				},
				saveActions = {
					cleanup = true,
					organizeImports = true,
				},
				cleanup = {
					actionsOnSave = {
						"addOverride",
						"addDeprecated",
						"stringConcatToTextBlock",
					},
				},
				sources = {
					organizeImports = {
						starThreshold = 9999,
						staticStarThreshold = 9999,
					},
				},
				compile = {
					nullAnalysis = {
						mode = "interactive",
						nonnull = {
							"javax.annotation.Nonnull",
							"org.springframework.lang.NonNull",
						},
						nullable = {
							"javax.annotation.Nullable",
							"org.springframework.lang.Nullable",
						},
					},
				},
				jdt = {
					ls = {
						lombokSupport = { enabled = true },
						protobufSupport = { enabled = true },
						androidSupport = { enabled = "auto" },
					},
				},
				workspaceCacheLimit = 90,
				symbols = {
					includeGeneratedCode = false,
					includeSourceMethodDeclarations = false,
				},
				search = { scope = "all" },
				foldingRange = { enabled = true },
				selectionRange = { enabled = true },
				typeHierarchy = { lazyLoad = false },
				edit = {
					smartSemicolonDetection = { enabled = false },
					validateAllOpenBuffersOnChanges = false,
				},
				updateImportsOnPaste = {
					enabled = true,
				},
				quickfix = { showAt = "line" },
				refactoring = {
					extract = {
						interface = {
							replace = true,
						},
					},
				},
				showBuildStatusOnStart = { enabled = "log" },
				progressReports = {
					enabled = true,
				},
				project = {
					importHint = true,
					importOnFirstTimeStartup = "automatic",
					referencedLibraries = { "lib/**/*.jar" },
					resourceFilters = { "node_modules", "\\.git" },
					encoding = "ignore",
				},
			},
		},
		capabilities = vim.tbl_deep_extend(
			"force",
			vim.lsp.protocol.make_client_capabilities(),
			require("blink.cmp").get_lsp_capabilities(),
			{
				workspace = {
					configuration = true,
				},
				textDocument = {
					completion = {
						completionItem = {
							snippetSupport = true,
						},
					},
				},
			}
		),
		on_attach = function(_, bufnr)
			setup_keymap(bufnr)
			jdtls.setup_dap({ hotcodereplace = "auto" })
			require("jdtls.dap").setup_dap_main_class_configs()
			jdtls_setup.add_commands()
		end,
		init_options = {
			bundles = get_bundles(),
			extendedClientCapabilities = extendedClientCapabilities,
		},
	}
	config.cmd = vim.tbl_filter(function(v)
		return v ~= nil
	end, config.cmd)
	jdtls.start_or_attach(config)
end
M.setup()
vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.wo[0][0].foldmethod = "expr"
vim.opt_local.formatoptions:remove({ "r", "o" })
