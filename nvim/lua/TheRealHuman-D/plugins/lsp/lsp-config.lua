return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"saghen/blink.cmp",
		},
		lazy = false,
		opts = {},
		config = function()
			local mason_lspconfig = require("mason-lspconfig")
			local blink = require("blink.cmp")
			local capabilities = vim.tbl_deep_extend(
				"force",
				{},
				vim.lsp.protocol.make_client_capabilities(),
				blink.get_lsp_capabilities()
			)
			mason_lspconfig.setup({
				automatic_enable = {
					exclude = { "jdtls", "ts_ls" },
				},
				automatic_installation = true,
				ensure_installed = {
					"lua_ls",
					"rust_analyzer",
					"pyright",
					"html",
					"cssls",
					"gopls",
					"lemminx",
				},
			})
			vim.lsp.config("lua_ls", {
				capabilities = capabilities,
				settings = {
					Lua = {
						diagnostics = {
							globals = { "vim" },
						},
					},
				},
			})
			vim.lsp.config("html", {
				capabilities = capabilities,
				filetypes = { "html" },
				init_options = {
					provideFormatter = false,
					embeddedLanguages = {
						css = true,
						javascript = true,
					},
					configurationSection = { "html", "css", "javascript" },
				},
				settings = {
					html = {
						format = {
							templating = true,
							wrapLineLength = 100,
							wrapAttributes = "auto",
						},
						hover = {
							documentation = true,
							references = true,
						},
					},
				},
			})
			vim.lsp.config("cssls", {
				capabilities = capabilities,
				filetypes = { "css", "scss", "less" },
				init_options = {
					provideFormatter = false,
				},
				settings = {
					css = {
						validate = true,
						lint = {
							unknownAtRules = "ignore",
						},
					},
					scss = {
						validate = true,
						lint = {
							unknownAtRules = "ignore",
						},
					},
					less = {
						validate = true,
					},
				},
			})
			vim.lsp.config("pyright", {
				capabilities = capabilities,
				cmd = { "pyright-langserver", "--stdio" },
				filetypes = { "python" },
				root_markers = {
					"pyrightconfig.json",
					"pyproject.toml",
					"setup.py",
					"setup.cfg",
					"requirements.txt",
					"Pipfile",
					".git",
				},
				settings = {
					python = {
						pyright = {
							disableOrganizeImports = false,
							disableTaggedHints = true,
						},
						analysis = {
							autoImportCompletions = true,
							autoSearchPaths = true,
							diagnosticMode = "workspace",
							useLibraryCodeForTypes = true,
							typeCheckingMode = "strict",
						},
						pythonPath = (function()
							local venv = vim.fn.getcwd() .. "/.venv/bin/python"
							if vim.fn.executable(venv) == 1 then
								return venv
							end
							return vim.fn.exepath("python3")
						end)(),
					},
				},
			})
			vim.lsp.config("lemminx", {
				capabilities = capabilities,
				settings = {
					filetypes = { "xml", "fxml", "svg" },
				},
			})
			vim.lsp.config("jsonls", {
				server_capabilities = {
					documentFormattingProvider = false,
				},
				settings = {
					json = {
						schemas = require("schemastore").json.schemas(),
						validate = { enable = true },
					},
				},
			})
			vim.lsp.config("tailwindcss", {
				capabilities = capabilities,
				init_options = {
					userLanguages = {
						elixir = "phoenix-heex",
						eruby = "erb",
						heex = "phoenix-heex",
					},
				},
				root_markers = {
					"tailwind.config.js",
					"tailwind.config.cjs",
					"tailwind.config.mjs",
					"tailwind.config.ts",
					"postcss.config.js",
					"postcss.config.cjs",
					"postcss.config.mjs",
					"postcss.config.ts",
				},
				single_file_support = false,
				filetypes = {
					"html",
					"css",
					"scss",
					"javascript",
					"typescript",
					"javascriptreact",
					"typescriptreact",
				},
				settings = {
					tailwindCSS = {
						experimental = {
							classRegex = {
								[[class: "([^"]*)]],
								[[className="([^"]*)]],
								{ [[clsx\(([^)]*)\)]], [["([^"]*)"]] },
								{ [[cva\(([^)]*)\)]], [["([^"]*)"]] },
								{ [[cn\(([^)]*)\)]], [["([^"]*)"]] },
							},
						},
						includeLanguages = {
							["ocaml.mlx"] = "html",
						},
					},
				},
			})
			vim.lsp.config("tsc", {
				capabilities = capabilities,
				root_markers = {
					"tsconfig.json",
					"jsconfig.json",
					"package.json",
				},
				filetypes = {
					"javascript",
					"javascriptreact",
					"javascript.jsx",
					"typescript",
					"typescriptreact",
					"typescript.tsx",
				},
				settings = {
					["js/ts"] = {
						implementationsCodeLens = {
							enabled = true,
							showOnAllClassMethods = true,
							showOnInterfaceMethods = true,
						},
						inlayHints = {
							enumMemberValues = { enabled = false },
							functionLikeReturnTypes = { enabled = false },
							parameterNames = {
								enabled = "none",
								suppressWhenArgumentMatchesName = true,
							},
							parameterTypes = { enabled = false },
							propertyDeclarationTypes = { enabled = false },
							variableTypes = { enabled = false },
						},
						referencesCodeLens = {
							enabled = true,
							showOnAllFunctions = true,
						},
					},
				},
			})
			vim.lsp.config("emmet_language_server", {
				capabilities = capabilities,
				filetypes = {
					"css",
					"html",
					"javascript",
					"typescript",
					"javascriptreact",
					"typescriptreact",
					"less",
					"sass",
					"scss",
					"vue",
					"svelte",
				},
				root_markers = {
					"package.json",
					".git",
				},
				init_options = {
					showAbbreviationSuggestions = true,
					showExpandedAbbreviation = "always",
					showSuggestionsAsSnippets = true,
					syntaxProfiles = {},
					variables = {},
				},
			})
			vim.lsp.config("sonarlint-language-server", {
				capabilities = capabilities,
			})
			vim.lsp.config("zls", {
				capabilities = capabilities,
				filetypes = { "zig" },
				root_markers = { "build.zig" },
				settings = {},
			})
			vim.lsp.config("clangd", {
				keys = {
					{ "<leader>cH", "<cmd>LspClangdSwitchSourceHeader<cr>", desc = "Switch Source/Header (C/C++)" },
				},
				root_markers = {
					"compile_commands.json",
					"compile_flags.txt",
					"configure.ac",
					"Makefile",
					"configure.ac",
					"configure.in",
					"config.h.in",
					"meson.build",
					"meson_options.txt",
					"build.ninja",
					".git",
				},
				capabilities = {
					offsetEncoding = { "utf-16" },
				},
				cmd = {
					"clangd",
					"--background-index",
					"--clang-tidy",
					"--header-insertion=iwyu",
					"--completion-style=detailed",
					"--function-arg-placeholders",
					"--fallback-style=llvm",
				},
				init_options = {
					usePlaceholders = true,
					completeUnimported = true,
					clangdFileStatus = true,
				},
			})
			vim.lsp.enable("zls")
			vim.lsp.enable("lua_ls")
			vim.lsp.enable("pyright")
			vim.lsp.enable("html")
			vim.lsp.enable("cssls")
			vim.lsp.enable("tailwindcss")
			vim.lsp.enable("gopls")
			vim.lsp.enable("jsonls")
			vim.lsp.enable("tsc")
			vim.lsp.enable("buf_ls")

			-- Setup Keymap
			vim.keymap.set("n", "<leader>ch", vim.lsp.buf.hover, { desc = "Code Hover Documentation" })
			vim.keymap.set("n", "<leader>cd", vim.lsp.buf.definition, { desc = "Code Goto Definition" })
			vim.keymap.set("n", "<leader>ct", vim.lsp.buf.type_definition, { desc = "Code Goto Type Definition" })
			vim.keymap.set({ "n", "v" }, "<leader>ca", function()
				require("fzf-lua").lsp_code_actions()
			end, { desc = "Code Actions" })
			vim.keymap.set("n", "<leader>cr", vim.lsp.buf.references, { desc = "Code Goto References" })
			vim.keymap.set("n", "<leader>ci", vim.lsp.buf.implementation, { desc = "Code Goto Implementation" })
			vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename Variable" })
			vim.keymap.set("n", "<leader>fm", function()
				local filetype = vim.bo.filetype
				local symbols_map = {
					python = {
						"class",
						"function",
						"method",
					},
					javascript = {
						"class",
						"function",
						"method",
					},
					javascriptreact = {
						"class",
						"function",
						"method",
					},
					typescript = {
						"class",
						"interface",
						"function",
						"method",
					},
					typescriptreact = {
						"class",
						"interface",
						"function",
						"method",
					},
					java = {
						"class",
						"interface",
						"method",
						"constructor",
						"enum",
					},
					lua = {
						"function",
						"method",
					},
					go = {
						"function",
						"method",
						"struct",
						"interface",
					},
					rust = {
						"function",
						"method",
						"struct",
						"enum",
					},
					c = {
						"function",
						"struct",
						"enum",
					},
					cpp = {
						"class",
						"function",
						"method",
						"struct",
						"enum",
					},
				}
				local symbols = symbols_map[filetype] or {
					"class",
					"function",
					"method",
				}
				require("fzf-lua").lsp_document_symbols({ symbols = symbols })
			end, {})
			vim.keymap.set("n", "<leader>fW", function()
				local filetype = vim.bo.filetype
				local symbols_map = {
					python = {
						"class",
						"function",
						"method",
					},
					javascript = {
						"class",
						"function",
						"method",
					},
					javascriptreact = {
						"class",
						"function",
						"method",
					},
					typescript = {
						"class",
						"interface",
						"function",
						"method",
					},
					typescriptreact = {
						"class",
						"interface",
						"function",
						"method",
					},
					java = {
						"class",
						"interface",
						"method",
						"constructor",
						"enum",
					},
					lua = {
						"function",
						"method",
					},
					go = {
						"function",
						"method",
						"struct",
						"interface",
					},
					rust = {
						"function",
						"method",
						"struct",
						"enum",
					},
					c = {
						"function",
						"struct",
						"enum",
					},
					cpp = {
						"class",
						"function",
						"method",
						"struct",
						"enum",
					},
				}
				local symbols = symbols_map[filetype] or {
					"class",
					"function",
					"method",
				}
				require("fzf-lua").lsp_live_workspace_symbols({
					symbols = symbols,
				})
			end)
			vim.lsp.log.set_level("info")
			local signs = {
				[vim.diagnostic.severity.ERROR] = "",
				[vim.diagnostic.severity.WARN] = "",
				[vim.diagnostic.severity.HINT] = "",
				[vim.diagnostic.severity.INFO] = "",
			}
			vim.diagnostic.config({
				signs = {
					text = signs,
				},
				virtual_text = true,
				underline = true,
				update_in_insert = true,
				float = {
					focusable = false,
					style = "minimal",
					border = "rounded",
					source = true,
				},
			})
		end,
	},
}
