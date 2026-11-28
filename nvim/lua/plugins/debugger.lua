return {
	"mfussenegger/nvim-dap",
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"nvim-neotest/nvim-nio",
		"theHamsta/nvim-dap-virtual-text",
		"leoluz/nvim-dap-go",
		"mfussenegger/nvim-dap-python",
		"Weissle/persistent-breakpoints.nvim",
	},
	config = function()
		local dap = require("dap")

		require("dap-go").setup()
		require("dap-python").setup("~/.virtualenvs/debugpy/bin/python")

		require("nvim-dap-virtual-text").setup({})
		vim.g.dap_virtual_text = true

		require("persistent-breakpoints").setup({
			load_breakpoints_event = { "BufReadPost" },
		})

		local dapui = require("dapui")
		dapui.setup({
			layouts = {
				{
					elements = {
						"breakpoints",
						"watches",
					},
					size = 50,
					position = "left",
				},
				{
					elements = {
						"scopes",
					},
					size = 15,
					position = "bottom",
				},
			},
		})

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
		require("persistent-breakpoints").setup({
			load_breakpoints_event = { "BufReadPost" },
			sign_priority = 20,
			use_signs = false,
		})

		vim.fn.sign_define("DapBreakpoint", { text = "🔴", texthl = "DapBreakpoint", numhl = "" })
		vim.fn.sign_define("DapBreakpointCondition", { text = "🔴", texthl = "DapBreakpointCondition", numhl = "" })
		vim.fn.sign_define("DapBreakpointRejected", { text = "🔴", texthl = "DapBreakpointRejected", numhl = "" })
		vim.fn.sign_define("DapStopped", { text = "🟡", texthl = "DapStopped", numhl = "" })

		-- Keymaps for debugging
		vim.keymap.set("n", "<leader>db", require("persistent-breakpoints.api").toggle_breakpoint)
		vim.keymap.set("n", "<leader>dc", dap.continue)
		vim.keymap.set("n", "<leader>dt", dapui.toggle)
	end,
}
