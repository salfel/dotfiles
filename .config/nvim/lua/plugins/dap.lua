return {
	"mfussenegger/nvim-dap",
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"nvim-neotest/nvim-nio",
		"leoluz/nvim-dap-go",
	},
	config = function()
		local dap = require("dap")
		local dapui = require("dapui")
		local wk = require("which-key")

		dapui.setup()

		dap.adapters.gdb = {
			type = "executable",
			command = "gdb",
			args = {
				"--quiet",
				"--interpreter=dap",
				"--eval-command",
				"set print pretty on",
			},
		}

		local gdb_launch = {
			name = "Launch with GDB",
			type = "gdb",
			request = "launch",
			program = function()
				return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
			end,
			cwd = "${workspaceFolder}",
			stopAtBeginningOfMainSubprogram = true,
			args = {},
		}
		dap.configurations.c = { gdb_launch }
		dap.configurations.cpp = { gdb_launch }
		dap.configurations.odin = { gdb_launch }

		dap.listeners.before.attach.dapui_config = function()
			dapui.open()
		end
		dap.listeners.before.launch.dapui_config = function()
			dapui.open()
		end
		dap.listeners.before.event_terminated.dapui_config = function()
			dapui.close()
		end
		dap.listeners.before.event_exited.dapui_config = function()
			dapui.close()
		end

		wk.add({
			{ "<leader>d", group = "Debug" },
			{
				"<leader>dt",
				dap.toggle_breakpoint,
				desc = "Toggle breakpoint",
			},
			{
				"<leader>dc",
				dap.continue,
				desc = "Continue",
			},
			{
				"<leader>do",
				dap.step_over,
				desc = "Step over",
			},
			{
				"<leader>di",
				dap.step_into,
				desc = "Step into",
			},
			{
				"<leader>dn",
				dap.step_out,
				desc = "Step out",
			},
			{
				"<leader>du",
				dapui.toggle,
				desc = "Toggle debug UI",
			},
			{
				"<leader>dr",
				dap.repl.toggle,
				desc = "Toggle debug REPL",
			},
			{
				"<leader>dq",
				dap.terminate,
				desc = "Terminate session",
			},
			{
				"<leader>de",
				dapui.eval,
				desc = "Evaluate expression",
				mode = { "n", "v" },
			},
		})
	end,
}
