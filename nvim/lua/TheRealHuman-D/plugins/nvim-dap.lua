return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"leoluz/nvim-dap-go",
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
		},
		config = function()
			local dap = require("dap")
			local dap_ui = require("dapui")
			local dap_go = require("dap-go")
			dap.adapters.codelldb = {
				type = "server",
				port = "${port}",
				executable = {
					command = "codelldb",
					args = { "--port", "${port}" },
				},
			}
			dap.adapters.gdb = {
				type = "executable",
				command = "gdb",
				args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
			}
			dap.configurations.c = {
				{
					name = "Launch",
					type = "codelldb",
					request = "launch",
					program = function()
						return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					cwd = "${workspaceFolder}",
					stopOnEntry = false,
				},
			}
			dap.configurations.cpp = dap.configurations.c
			dap.defaults.java.exception_breakpoints = { "uncaught" }
			dap.defaults.fallback.exception_breakpoints = { "uncaught" }
			dap.defaults.java.initialize_timeout_sec = 10
			dap.defaults.fallback.initialize_timeout_sec = 10
			dap_ui.setup()
			dap_go.setup()
			dap.listeners.before.launch.dapui_config = function()
				dap_ui.open()
			end
			dap.listeners.before.attach.dapui_config = function()
				dap_ui.open()
			end
			dap.listeners.before.event_terminated.dapui_config = function()
				dap_ui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				dap_ui.close()
			end
			vim.keymap.set("n", "<leader>dt", dap.toggle_breakpoint, { desc = "Debug Toggle Breakpoint" })
			vim.keymap.set("n", "<leader>ds", function()
				if vim.bo.filetype == "java" then
					require("jdtls.dap").setup_dap_main_class_configs({
						on_ready = function()
							dap.continue()
						end,
					})
				else
					dap.continue()
				end
			end, { desc = "Debug Start" })
			vim.keymap.set("n", "<leader>dc", function()
				if dap.session() then
					dap.terminate()
					vim.defer_fn(function()
						if dap.session() then
							dap.disconnect({ terminateDebuggee = true })
							dap.close()
						end
					end, 1000)
				end
				require("dapui").close()
			end, { desc = "Debug Close" })
			dap.set_log_level("TRACE")
		end,
	},
	{
		"jay-babu/mason-nvim-dap.nvim",
		config = function()
			require("mason-nvim-dap").setup({
				ensure_installed = { "debugpy", "java-debug-adapter", "java-test" },
			})
		end,
	},
	{
		"thehamsta/nvim-dap-virtual-text",
		config = function()
			require("nvim-dap-virtual-text").setup()
		end,
	},
}
