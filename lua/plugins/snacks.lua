return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	---type snacks.Config
	opts = {
		-- your configuration comes here
		-- or leave it empty to use the default settings
		-- refer to the configuration section below
		animate = { enabled = true },
		bigfile = { enabled = true },
		bufdelete = { enabled = true },
		colorschemes = {
			enabled = true,
			paths = {},
		},
		--dashboard = { enabled = true },
		dashboard = {
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 2 },
				{ section = "startup" },
			},
			-- sections = {
			-- 	{ section = "header", col = 1, row = 1, height = 9 },
			-- 	{ section = "keys", gap = 1, padding = 2, col = 1, row = 10 },
			-- 	{ section = "startup", col = 1, row = 15 },
			--              {
			--                  icon = "O ",
			--                  title = "Config Files",
			--                  pane = 2,
			--                  padding = 1,
			--              },
			--              {
			--                  section = "terminal",
			--                  cmd = "spf",
			--                  pane = 2,
			--                  indent = 4,
			--                  height = 30,
			--              },
			-- },
		},
		debug = { enabled = true },
		explorer = { enabled = false },
		git = { enabled = true },
		gitbrowse = { enabled = true },
		indent = { enabled = false },
		image = { enabled = true },
		input = { enabled = true },
		layout = { enabled = true },
		lazygit = { enabled = true },
		picker = {
			enabled = true,
			floating = true,
			style = "minimal",
			relative = "editor",
			border = "rounded",
			winblend = 100, --透明度0-100
			previewers = {
				diff = {
					builtin = false,
					cmd = { "delta" },
				},
				git = {
					builtin = false,
					args = {},
				},
			},
			sources = {
				spelling = {
					layout = {
						preset = "select",
					},
				},
			},
			win = {
				input = {
					keys = {
						["<Tab>"] = { "select_and_prev", mode = { "i", "n" } },
						["<S-Tab>"] = { "select_and_next", mode = { "i", "n" } },
						["<A-Up>"] = { "history_back", mode = { "i", "n" } },
						["<A-Down>"] = { "history_forward", mode = { "i", "n" } },
						["<A-j>"] = { "list_down", mode = { "i", "n" } },
						["<A-k>"] = { "list_up", mode = { "i", "n" } },
						["<A-u>"] = { "list_scroll_up", mode = { "i", "n" } },
						["<A-d>"] = { "list_scrool_down", mode = { "i", "n" } },
						["<C-u>"] = { "preview_scroll_up", mode = { "i", "n" } },
						["<C-d>"] = { "preview_scroll_down", mode = { "i", "n" } },
					},
				},
			},
			layout = {
				--preset = "telescope",
			},
		},
		notifier = {
			enabled = true,
			style = "notification",
		},
		notify = { enabled = true },
		profiler = { enabled = true },
		quickfile = { enabled = true },
		rename = { enabled = true },
		scope = {
			enabled = true,
			cursor = false,
		},
		scratch = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = true },
		styles = {
			terminal = {
				--terminal = "/usr/bin/bash", -- 默认终端为 pwsh
				relative = "editor",
				border = "rounded",
				position = "bottom", -- float
				backdrop = 60,
				height = 0.36,
				width = 1, -- 0.9
				zindex = 50,
			},
		},
		terminal = {
			enabled = true,
			--nil,
			--{ cmd = "/usr/bin/bash" },
		},
		toggle = { enabled = true },
		win = { enabled = true },
		words = { enabled = true },
	},
	keys = {
		{
			"<A-d>",
			function()
				require("snacks").bufdelete()
			end,
			desc = "[Snacks] Delete buffer",
		},
		{
			"<leader>gb",
			function()
				require("snacks").git.blame_line()
			end,
			desc = "[Snacks] Git blame line",
		},
		{
			"<leader>gB",
			function()
				require("snacks").gitbrowse()
			end,
			desc = "[Snacks] Git browse",
		},
		-- {
		-- 	"<leader>lg",
		-- 	function()
		-- 		require("snacks").lazygit()
		-- 	end,
		-- 	desc = "[Snacks] Lazygit",
		-- },
		-- notifications
		{
			"<leader>sn",
			function()
				require("snacks").picker.notifications()
			end,
			desc = "[Snacks] Notification history",
		},
		{
			"<leader>n",
			function()
				require("snacks").notifier.show_history()
			end,
			desc = "[Snacks] Notification history",
		},
		{
			"<leader>un",
			function()
				require("snacks").notifier.hide()
			end,
			desc = "[Snacks] Dismiss all notifications",
		},
		-- pickers & exploration & finds & grep
		{
			"<leader>sF",
			function()
				require("snacks").picker.smart()
			end,
			desc = "[Snacks] Smart find files",
		},
		{
			"<leader>sb",
			function()
				require("snacks").picker.buffers()
			end,
			desc = "[Snacks] Buffers",
		},
		{
			"<leader>sf",
			function()
				require("snacks").picker.files()
			end,
			desc = "[Snacks] Find files",
		},
		{
			"<leader>ff",
			function()
				require("snacks").picker.files()
			end,
			desc = "[Snacks] Find files",
		},
		{
			"<leader>sp",
			function()
				require("snacks").picker.projects()
			end,
			desc = "[Snacks] Projects",
		},
		{
			"<leader>sr",
			function()
				require("snacks").picker.recent()
			end,
			desc = "[Snacks] Recent",
		},
		{
			"<leader>sg",
			function()
				require("snacks").picker.grep()
			end,
			desc = "[Snacks] Grep",
		},
		{
			"<leader>fg",
			function()
				require("snacks").picker.grep()
			end,
			desc = "[Snacks] Grep",
		},
		-- keymaps search
		{
			"<leader>sk",
			function()
				require("snacks").picker.keymaps()
			end,
			desc = "[Snacks] Keymaps",
		},
        {
            "<leader>fh",
            function()
                require("snacks").picker.help {layout = 'dropdown'}
            end,
            desc = "[Snacks] Find Help"
        },
		-- other search keymaps
		{
			"<leader>s/",
			function()
				require("snacks").picker.search_history()
			end,
			desc = "[Snacks] Search history",
		},
		{
			"<leader>sc",
			function()
				require("snacks").picker.commands()
			end,
			desc = "[Snacks] Commands",
		},
		{
			"<leader>s:",
			function()
				require("snacks").picker.command_history()
			end,
			desc = "[Snacks] Command history",
		},
		{
			"<leader>su",
			function()
				require("snacks").picker.undo()
			end,
			desc = "[Snacks] Undo history",
		},
		-- terminal
		{
			"<leader>st",
			function()
				require("snacks").terminal()
			end,
			desc = "[Snacks] Toggle terminal",
			mode = { "n", "t" },
		},
	},
}
