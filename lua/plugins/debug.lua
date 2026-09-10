-- 代码调试
return {
	{
		-- 调试核心功能
		"mfussenegger/nvim-dap",
		--event = "VeryLazy",
		-- lazy = true,
		-- cmd = { "DapContinue", "DapToggleBreakpoint" },
		optional = true,
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
			"theHamsta/nvim-dap-virtual-text",
			"mfussenegger/nvim-dap-python",
            -- stylua: ignore
            keys = {
                { "<leader>dPt", function() require('dap-python').test_method() end, desc = "Debug Method", ft = "python" },
                { "<leader>dPc", function() require('dap-python').test_class() end, desc = "Debug Class", ft = "python" },
            },
			config = function()
				require("dap-python").setup("debugpy-adapter")
			end,
		},
		config = function()
			local dap = require("dap")

			-- NOTE: configure adapters
			--
			dap.adapters.cppdbg = {
				id = "cppdbg",
				type = "executable",
				command = "OpenDebugAD7", -- or if not in $PATH: "/absolute/path/to/OpenDebugAD7"
				options = { detached = false },
			}
			-- dap.adapters.codelldb = {
			-- 	type = "executable",
			-- 	command = "codelldb", -- or if not in $PATH: "/absolute/path/to/OpenDebugAD7"
			-- }
			dap.adapters.gdb = {
				type = "executable",
				command = "gdb",
				args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
			}

			-- NOTE: filetype configurations
			--
			dap.configurations.cpp = dap.configurations.cpp or {}
			dap.configurations.c = dap.configurations.c or {}

			vim.list_extend(dap.configurations.c, {
				{
					name = "Launch file", -- 配置名称，在调试时会看到
					type = "cppdbg",
					request = "launch",
					-- program 是必需项。这里配置为一个函数，每次调试前都会询问可执行文件的路径
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					cwd = "${workspaceFolder}", -- 调试器的工作目录
					stopAtEntry = true, -- 是否在 main 函数入口自动停下
				},
				{
					name = "Launch",
					type = "gdb",
					request = "launch",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					cwd = "${workspaceFolder}",
					stopAtEntry = true,
				},
			})
			vim.list_extend(dap.configurations.cpp, {
				{
					name = "Launch (gdb)",
					type = "cppdbg",
					MIMode = "gdb",
					request = "launch",
					miDebuggerPath = "/usr/bin/gdb",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					cwd = "${workspaceFolder}",
					setupCommands = {
						{
							description = "Enable pretty-printing for gdb",
							ignoreFailures = true,
							text = "-enable-pretty-printing",
						},
					},
					stopAtBeginningOfMainSubprogram = false,
				},
				{
					name = "Select and attach to process",
					type = "cppdbg",
					request = "attach",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					pid = function()
						local name = vim.fn.input("Executable name (filter): ")
						return require("dap.utils").pick_process({ filter = name })
					end,
					cwd = "${workspaceFolder}",
				},
			})

			dap.configurations.python = dap.configurations.python or {}
			vim.list_extend(dap.configurations.python, {
				{
					type = "python",
					request = "launch",
					name = "file:args (cwd)",
					program = "${file}",
					args = function()
						local args_string = vim.fn.input("Arguments: ")
						local utils = require("dap.utils")
						if utils.splitstr and vim.fn.has("nvim-0.10") == 1 then
							return utils.splitstr(args_string)
						end
						return vim.split(args_string, " +")
					end,
					console = "integratedTerminal",
					cwd = vim.fn.getcwd(),
				},
				{
					MIMode = "gdb",
					args = {
						"${workspaceFolder}/Gaudi/Gaudi/scripts/gaudirun.py",
						"${file}",
					},
					cwd = "${fileDirname}",
					externalConsole = false,
					miDebuggerPath = "${workspaceFolder}/Moore/gdb",
					name = "GDB: gaudirun.py (Moore)",
					program = function()
						local result = vim.system({ "utils/run-env", "Gaudi", "which", "python3" }, { text = true })
							:wait()
						return vim.trim(result.stdout)
					end,
					request = "launch",
					setupCommands = {
						{
							description = "Enable pretty-printing for gdb",
							ignoreFailures = true,
							text = "-enable-pretty-printing",
						},
					},
					type = "cppdbg",
					preLaunchTask = "make fast/Rec",
				},
				{
					MIMode = "gdb",
					args = {
						"${workspaceFolder}/Gaudi/Gaudi/scripts/gaudirun.py",
						"${file}",
					},
					cwd = "${fileDirname}",
					externalConsole = false,
					-- miDebuggerPath = '${workspaceFolder}/${input:lhcbProject}/gdb',
					miDebuggerPath = function()
						local project = vim.fn.input("Project name: ", "Moore")
						return "${workspaceFolder}/" .. project .. "/gdb"
					end,
					name = "GDB: gaudirun.py",
					program = function()
						local result = vim.system({ "utils/run-env", "Gaudi", "which", "python3" }, { text = true })
							:wait()
						return vim.trim(result.stdout)
					end,
					request = "launch",
					setupCommands = {
						{
							description = "Enable pretty-printing for gdb",
							ignoreFailures = true,
							text = "-enable-pretty-printing",
						},
					},
					type = "cppdbg",
				},
				{
					MIMode = "gdb",
					args = {
						"qmtexec",
						"${file}",
					},
					cwd = "${fileDirname}",
					externalConsole = false,
					miDebuggerPath = "${workspaceFolder}/Gaudi/gdb",
					name = "GDB: qmtexec",
					program = function()
						local project = vim.fn.input("Project name: ", "Moore")
						return "${workspaceFolder}/" .. project .. "/run"
					end,
					request = "launch",
					setupCommands = {
						{
							description = "Enable pretty-printing for gdb",
							ignoreFailures = true,
							text = "-enable-pretty-printing",
						},
					},
					type = "cppdbg",
				},
				{
					MIMode = "gdb",
					miDebuggerPath = "${workspaceFolder}/Gaudi/Gaudi/gdb",
					name = "GDB: attach",
					processId = "${command:pickProcess}",
					program = "/cvmfs/lhcb.cern.ch/lib/lcg/releases/Python/3.9.12-9a1bc/x86_64-el9-gcc13-opt/bin/python",
					request = "attach",
					setupCommands = {
						{
							description = "Enable pretty-printing for gdb",
							ignoreFailures = true,
							text = "-enable-pretty-printing",
						},
					},
					type = "cppdbg",
				},
			})
			dap.configurations.qmt = dap.configurations.python
		end,
	},
	{
		-- 调试界面
		"rcarriga/nvim-dap-ui",
		--event = "VeryLazy",
		lazy = true,
		dependencies = {
			"mfussenegger/nvim-dap",
			"theHamsta/nvim-dap-virtual-text",
			"nvim-neotest/nvim-nio",
		},
		keys = {
			"<leader>db",
			"<leader>ds",
			"<leader>du",
			"<F1>",
			"<F2>",
			"<F3>",
			"<F4>",
			"<F5>",
			"<F6>",
			"<F7>",
		},
		config = function()
			require("nvim-dap-virtual-text").setup({ commented = true, virt_text_pos = "eol" })
			--require("noice").setup()
			local ok, noice = pcall(require, "noice")
			if ok then
				noice.setup()
			end
			-- UI responsiveness
			local dap, dapui = require("dap"), require("dapui")
			dap.listeners.before.attach.dapui_config = function()
				dapui.open({ reset = true })
			end
			dap.listeners.before.launch.dapui_config = function()
				dapui.open({ reset = true })
			end
			dap.listeners.before.event_terminated.dapui_config = function()
				dapui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				dapui.close()
			end

			-- customize UI layout
			dapui.setup({
				expand_lines = false,
				layouts = {
					{
						position = "left",
						size = 0.26,
						elements = {
							{ id = "stacks", size = 0.18 }, -- 线程和起始帧
							{ id = "scopes", size = 0.47 }, -- 局部变量和调试器可用作用域
							{ id = "breakpoints", size = 0.13 }, -- 核心断点列表
							{ id = "watches", size = 0.22 }, -- 监视表达式
						},
					},
					{
						position = "bottom",
						size = 0.32,
						elements = {
							{ id = "repl", size = 0.26 },
							{ id = "console", size = 0.74 },
						},
					},
				},
			})

			-- Custom breakpoint icons
			--  |  | 
			vim.fn.sign_define(
				"DapBreakpoint",
				{ text = "", texthl = "DapBreakpoint", linehl = "", numhl = "DapBreakpoint" }
			)
			vim.fn.sign_define("DapBreakpointCondition", {
				text = "",
				texthl = "DapBreakpointCondition",
				linehl = "DapBreakpointCondition",
				numhl = "DapBreakpointCondition",
			})
			vim.fn.sign_define(
				"DapStopped",
				{ text = "", texthl = "DapStopped", linehl = "DapStopped", numhl = "DapStopped" }
			)

			-- keymaps
			vim.keymap.set("n", "<leader>du", function()
				dapui.toggle({ reset = true })
			end, { desc = "Debug: Toggle UI" })
			vim.keymap.set("n", "<F1>", function()
				dapui.toggle({ reset = true })
			end, { desc = "Debug: Toggle UI" })
			vim.keymap.set("n", "<leader>ds", dap.continue, { desc = "Debug:  Start/Continue" })
			vim.keymap.set("n", "<F2>", dap.continue, { desc = "Debug:  Start/Continue" })
			vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "Debug:  Step into" })
			vim.keymap.set("n", "<F3>", dap.step_into, { desc = "Debug:  Step into" })
			vim.keymap.set("n", "<leader>do", dap.step_over, { desc = "Debug:  Step over" })
			vim.keymap.set("n", "<F4>", dap.step_over, { desc = "Debug:  Step over" })
			vim.keymap.set("n", "<leader>dO", dap.step_out, { desc = "Debug:  Step out" })
			vim.keymap.set("n", "<F5>", dap.step_out, { desc = "Debug:  Step out" })
			vim.keymap.set("n", "<leader>dq", dap.close, { desc = "Debug: Close session" })
			vim.keymap.set("n", "<leader>dr", dap.restart_frame, { desc = "Debug: Restart frame" })
			vim.keymap.set("n", "<F6>", dap.restart, { desc = "Debug: Start over" })
			-- vim.keymap.set('n', '<F6>', function()
			--   pcall(function() dap.terminate() end)
			--   vim.defer_fn(function()
			--   pcall(function() dap.continue() end)
			--   end, 500)
			-- end, { desc = 'DAP: Start over' })
			vim.keymap.set("n", "<leader>dt", dap.terminate, { desc = "Debug:  Terminate session" })
			vim.keymap.set("n", "<F7>", dap.terminate, { desc = " Terminate session" })

			vim.keymap.set("n", "<leader>dc", dap.run_to_cursor, { desc = "Debug: Run to Cursor" })
			vim.keymap.set("n", "<leader>dR", dap.repl.toggle, { desc = "Debug: Toggle REPL" })
			vim.keymap.set("n", "<leader>dh", require("dap.ui.widgets").hover, { desc = "Debug: Hover" })

			vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Debug: Breakpoint" })
			vim.keymap.set("n", "<leader>dB", function()
				local input = vim.fn.input("Condition for breakpoint:")
				dap.set_breakpoint(input)
			end, { desc = "Debug: Conditional Breakpoint" })
			vim.keymap.set("n", "<leader>dD", dap.clear_breakpoints, { desc = "Debug: Clear Breakpoints" })
		end,
	},
	{
		-- python debugger
		"mfussenegger/nvim-dap-python",
		lazy = true,
		dependencies = {
			"mfussenegger/nvim-dap",
			"rcarriga/nvim-dap-ui",
		},
		keys = {
			{ "<leader>db", ft = "python", desc = "[Dap] Add Breakpoint" },
			{ "<leader>ds", ft = "python", desc = "[Dap] Start Debug" },
			{ "<leader>du", ft = "python", desc = "[Dap] Toggle UI" },
		},
		config = function()
			local path = "~/.local/share/nvim/mason/packages/debugpy/venv/bin/python"
			require("dap-python").setup(path)
		end,
	},
}
