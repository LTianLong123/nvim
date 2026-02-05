-- snacks插件集合
return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		animate = {
			enabled = true,
			duration = 20, -- ms per step
			easing = "linear",
			fps = 120, -- frames per second. Global setting for all animations
		},
		bigfile = {
			enabled = false,
			notify = true, -- show notification when big file detected
			size = 1.5 * 1024 * 1024, -- 1.5MB
			line_length = 1000, -- average line length (useful for minified files)
		},
		bufdelete = { enabled = true },
		colorschemes = {
			enabled = true,
			paths = {},
		},
		dashboard = {
			enabled = true,
			width = 50, --64
			pane_gap = 4,
			autokeys = "1234567890abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", -- autokey sequence
			preset = {
				pick = nil,
				keys = {
					{
						icon = " ",
						key = "f",
						desc = "Find File",
						action = ":lua Snacks.dashboard.pick('files')",
						indent = 0,
						padding = 1,
						gap = 1,
					},
					{
						icon = " ",
						key = "m",
						desc = "Mini Files",
						action = ":lua MiniFiles.open()",
						indent = 0,
						padding = 1,
						gap = 1,
					},
					{
						icon = " ",
						key = "n",
						desc = "New File",
						--action = ":enew | startinsert",
						action = ":enew | lua require('bufferline').setup(opts) require('lualine').setup(opts)",
						indent = 0,
						padding = 1,
						gap = 1,
					},
					{
						icon = " ",
						key = "g",
						desc = "Find Text",
						action = ":lua Snacks.dashboard.pick('live_grep')",
						indent = 0,
						padding = 1,
						gap = 1,
					},
					{
						icon = " ",
						key = "r",
						desc = "Recent Files",
						action = ":lua Snacks.dashboard.pick('oldfiles')",
						indent = 0,
						padding = 1,
						gap = 1,
					},
					{
						icon = " ",
						key = "c",
						desc = "Config",
						action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
						indent = 0,
						padding = 1,
						gap = 1,
					},
					{
						icon = " ",
						key = "C",
						desc = "ColorScheme",
						action = ":lua Snacks.picker.colorschemes()",
						indent = 0,
						padding = 1,
						gap = 1,
					},
					-- {
					-- 	icon = " ",
					-- 	key = "s",
					-- 	desc = "Restore Session",
					-- 	section = "session",
					-- 	indent = 0,
					-- 	padding = 1,
					-- 	gap = 1,
					-- },
					{
						icon = "󰒲 ",
						key = "L",
						desc = "Lazy",
						action = ":Lazy",
						enabled = package.loaded.lazy ~= nil,
						indent = 0,
						padding = 1,
						gap = 1,
					},
					{ icon = " ", key = "q", desc = "Quit", action = ":qa", indent = 0, padding = 2, gap = 1 },
				},
				-- 				header = [[
				-- ███╗   ██╗ ███████╗  ██████╗  ██╗   ██╗ ██╗ ███╗   ███╗
				-- ████╗  ██║ ██╔════╝ ██╔═══██╗ ██║   ██║ ██║ ████╗ ████║
				-- ██╔██╗ ██║ █████╗   ██║   ██║ ██║   ██║ ██║ ██╔████╔██║
				-- ██║╚██╗██║ ██╔══╝   ██║   ██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║
				-- ██║ ╚████║ ███████╗ ╚██████╔╝  ╚████╔╝  ██║ ██║ ╚═╝ ██║
				-- ╚═╝  ╚═══╝ ╚══════╝  ╚═════╝    ╚═══╝   ╚═╝ ╚═╝     ╚═╝]],
				header = [[
██████████████████████████████████████████████████████████████████████
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
######################################################################
######################################################################
######################################################################
======================================================================
======================================================================
======================================================================
......................................................................
......................................................................
......................................................................
......................................................................
-                                                                    -
-      ███╗   ██╗ ███████╗  ██████╗  ██╗   ██╗ ██╗ ███╗   ███╗       -
-      ████╗  ██║ ██╔════╝ ██╔═══██╗ ██║   ██║ ██║ ████╗ ████║       -
-      ██╔██╗ ██║ █████╗   ██║   ██║ ██║   ██║ ██║ ██╔████╔██║       -
-      ██║╚██╗██║ ██╔══╝   ██║   ██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║       -
-      ██║ ╚████║ ███████╗ ╚██████╔╝  ╚████╔╝  ██║ ██║ ╚═╝ ██║       -
-      ╚═╝  ╚═══╝ ╚══════╝  ╚═════╝    ╚═══╝   ╚═╝ ╚═╝     ╚═╝       -
-                                                                    -
......................................................................
......................................................................
......................................................................
......................................................................
======================================================================
======================================================================
======================================================================
######################################################################
######################################################################
######################################################################
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
██████████████████████████████████████████████████████████████████████
]],
			},
			sections = {
				{
					pane = 1,
					{ section = "header" },
				},
				{
					pane = 2,
					--{ section = "header" },
					{ section = "keys", gap = 1, padding = 1, indent = 0 },
					{
						icon = " ",
						title = "Recent Files",
						section = "recent_files",
						indent = 2,
						padding = { 1, 1 },
						height = 5,
					},
					{
						icon = " ",
						title = "Projects",
						section = "projects",
						indent = 2,
						padding = { 1, 1 },
						height = 5,
					},
					-- {
					--     section = "terminal",
					--     cmd = "fortune",
					--     random = 10,
					--     indent = 0,
					--     padding = 1,
					--     height = 2,
					-- },
					{ section = "startup", padding = { 2, 0 } },
				},
			},
		},
		debug = { enabled = true },
		dim = {
			enabled = true,
			scope = {
				min_size = 5,
				max_size = 20,
				siblings = true,
			},
			-- animate scopes. Enabled by default for Neovim >= 0.10
			-- Works on older versions but has to trigger redraws during animation.
			animate = {
				enabled = vim.fn.has("nvim-0.10") == 1,
				easing = "outQuad",
				duration = {
					step = 20, -- ms per step
					total = 300, -- maximum duration
				},
			},
			-- what buffers to dim
			filter = function(buf)
				return vim.g.snacks_dim ~= false and vim.b[buf].snacks_dim ~= false and vim.bo[buf].buftype == ""
			end,
		},
		explorer = {
			enabled = true,
			replace_netrw = true, -- Replace netrw with the snacks explorer
			trash = true, -- Use the system trash when deleting files
		},
		gh = {
			--- Keymaps for GitHub buffers
			keys = {
				select = { "<cr>", "gh_actions", desc = "Select Action" },
				edit = { "i", "gh_edit", desc = "Edit" },
				comment = { "a", "gh_comment", desc = "Add Comment" },
				close = { "c", "gh_close", desc = "Close" },
				reopen = { "o", "gh_reopen", desc = "Reopen" },
			},
			wo = {
				breakindent = true,
				wrap = true,
				showbreak = "",
				linebreak = true,
				number = false,
				relativenumber = false,
				foldexpr = "v:lua.vim.treesitter.foldexpr()",
				foldmethod = "expr",
				concealcursor = "n",
				conceallevel = 2,
				list = false,
				-- winhighlight = require("snacks").util.winhl({
				-- 	Normal = "SnacksGhNormal",
				-- 	NormalFloat = "SnacksGhNormalFloat",
				-- 	FloatBorder = "SnacksGhBorder",
				-- 	FloatTitle = "SnacksGhTitle",
				-- 	FloatFooter = "SnacksGhFooter",
				-- }),
			},
			bo = {},
			diff = {
				min = 4, -- minimum number of lines changed to show diff
				wrap = 80, -- wrap diff lines at this length
			},
			scratch = {
				height = 15, -- height of scratch window
			},
			icons = {
				logo = " ",
				user = " ",
				checkmark = " ",
				crossmark = " ",
				block = "■",
				file = " ",
				checks = {
					pending = " ",
					success = " ",
					failure = "",
					skipped = " ",
				},
				issue = {
					open = " ",
					completed = " ",
					other = " ",
				},
				pr = {
					open = " ",
					closed = " ",
					merged = " ",
					draft = " ",
					other = " ",
				},
				review = {
					approved = " ",
					changes_requested = " ",
					commented = " ",
					dismissed = " ",
					pending = " ",
				},
				merge_status = {
					clean = " ",
					dirty = " ",
					blocked = " ",
					unstable = " ",
				},
				reactions = {
					thumbs_up = "👍",
					thumbs_down = "👎",
					eyes = "👀",
					confused = "😕",
					heart = "❤️",
					hooray = "🎉",
					laugh = "😄",
					rocket = "🚀",
				},
			},
		},
		git = { enabled = true },
		gitbrowse = { enabled = true },
		indent = { enabled = true },
		image = { enabled = true },
		input = { enabled = true },
		layout = { enabled = true },
		lazygit = {
			enabled = false,
			-- automatically configure lazygit to use the current colorscheme
			-- and integrate edit with the current neovim instance
			configure = true,
			-- extra configuration for lazygit that will be merged with the default
			-- snacks does NOT have a full yaml parser, so if you need `"test"` to appear with the quotes
			-- you need to double quote it: `"\"test\""`
			config = {
				os = { editPreset = "nvim-remote" },
				gui = {
					-- set to an empty string "" to disable icons
					nerdFontsVersion = "3",
				},
			},
			--theme_path = svim.fs.normalize(vim.fn.stdpath("cache") .. "/lazygit-theme.yml"),
			-- Theme for lazygit
			theme = {
				[241] = { fg = "Special" },
				activeBorderColor = { fg = "MatchParen", bold = true },
				cherryPickedCommitBgColor = { fg = "Identifier" },
				cherryPickedCommitFgColor = { fg = "Function" },
				defaultFgColor = { fg = "Normal" },
				inactiveBorderColor = { fg = "FloatBorder" },
				optionsTextColor = { fg = "Function" },
				searchingActiveBorderColor = { fg = "MatchParen", bold = true },
				selectedLineBgColor = { bg = "Visual" }, -- set to `default` to have no background colour
				unstagedChangesColor = { fg = "DiagnosticError" },
			},
			win = {
				style = "lazygit",
			},
		},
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
			style = "notification", --compact | notification
			timeout = 3000, -- default timeout in ms
			width = { min = 40, max = 0.4 },
			height = { min = 1, max = 0.6 },
			-- editor margin to keep free. tabline and statusline are taken into account automatically
			margin = { top = 0, right = 1, bottom = 0 },
			padding = true, -- add 1 cell of left/right padding to the notification window
			gap = 0, -- gap between notifications
			sort = { "level", "added" }, -- sort by level and time
			-- minimum log level to display. TRACE is the lowest
			-- all notifications are stored in history
			level = vim.log.levels.TRACE,
			icons = {
				error = " ",
				warn = " ",
				info = " ",
				debug = " ",
				trace = " ",
			},
			-- keep = function(notif)
			-- 	return vim.fn.getcmdpos() > 0
			-- end,
			top_down = true, -- place notifications from top to bottom
			date_format = "%R", -- time format for notifications
			-- format for footer when more lines are available
			-- `%d` is replaced with the number of lines.
			-- only works for styles with a border
			---@type string|boolean
			more_format = " ↓ %d lines ",
			refresh = 50, -- refresh at most every 50ms
		},
		notify = { enabled = true },
		profiler = { enabled = false },
		quickfile = {
			enabled = true,
			-- any treesitter langs to exclude
			exclude = { "latex" },
		},
		rename = { enabled = true },
		scope = {
			enabled = true,
			cursor = false,
		},
		scratch = {
			enabled = true,
			name = "Scratch",
			ft = function()
				if vim.bo.buftype == "" and vim.bo.filetype ~= "" then
					return vim.bo.filetype
				end
				return "markdown"
			end,
			---@type string|string[]?
			icon = nil, -- `icon|{icon, icon_hl}`. defaults to the filetype icon
			root = vim.fn.stdpath("data") .. "/scratch",
			autowrite = true, -- automatically write when the buffer is hidden
			-- unique key for the scratch file is based on:
			-- * name
			-- * ft
			-- * vim.v.count1 (useful for keymaps)
			-- * cwd (optional)
			-- * branch (optional)
			filekey = {
				id = nil, ---@type string? unique id used instead of name for the filename hash
				cwd = true, -- use current working directory
				branch = true, -- use current branch name
				count = true, -- use vim.v.count1
			},
			win = { style = "scratch" },
			win_by_ft = {
				lua = {
					keys = {
						["source"] = {
							"<cr>",
							function(self)
								local name = "scratch." .. vim.fn.fnamemodify(vim.api.nvim_buf_get_name(self.buf), ":e")
								require("snacks").debug.run({ buf = self.buf, name = name })
							end,
							desc = "Source buffer",
							mode = { "n", "x" },
						},
					},
				},
			},
		},
		scroll = { enabled = true },
		statuscolumn = {
			enabled = true,
			left = { "mark", "sign" }, -- priority of signs on the left (high to low)
			right = { "fold", "git" }, -- priority of signs on the right (high to low)
			-- left = { "fold", "git" },
			-- right = { "mark", "sign" },
			folds = {
				open = true, -- show open fold icons
				git_hl = true, -- use Git Signs hl for fold icons
			},
			git = {
				-- patterns to match Git signs
				patterns = { "GitSign", "MiniDiffSign" },
			},
			refresh = 50, --ms
		},
		styles = {
			blame_line = {
				width = 0.6,
				height = 0.6,
				border = true,
				title = " Git Blame ",
				title_pos = "center",
				ft = "git",
			},
			dashboard = {
				zindex = 10,
				height = 0,
				width = 0,
				bo = {
					bufhidden = "wipe",
					buftype = "nofile",
					buflisted = false,
					filetype = "snacks_dashboard",
					swapfile = false,
					undofile = false,
				},
				wo = {
					colorcolumn = "",
					cursorcolumn = false,
					cursorline = false,
					foldmethod = "manual",
					list = false,
					number = false,
					relativenumber = false,
					sidescrolloff = 0,
					signcolumn = "no",
					spell = false,
					statuscolumn = "",
					statusline = "",
					winbar = "",
					winhighlight = "Normal:SnacksDashboardNormal,NormalFloat:SnacksDashboardNormal",
					wrap = false,
				},
			},
			float = {
				position = "float",
				backdrop = 60,
				height = 0.9,
				width = 0.9,
				zindex = 50,
			},
			help = {
				position = "float",
				backdrop = false,
				border = "top",
				row = -1,
				width = 0,
				height = 0.3,
			},
			minimal = {
				wo = {
					cursorcolumn = false,
					cursorline = false,
					cursorlineopt = "both",
					colorcolumn = "",
					fillchars = "eob: ,lastline:…",
					foldcolumn = "0",
					list = false,
					listchars = "extends:…,tab:  ",
					number = false,
					relativenumber = false,
					signcolumn = "no",
					spell = false,
					winbar = "",
					statuscolumn = "",
					wrap = false,
					sidescrolloff = 0,
				},
			},
			notification = {
				border = true,
				zindex = 100,
				ft = "markdown",
				wo = {
					winblend = 5,
					wrap = false,
					conceallevel = 2,
					colorcolumn = "",
				},
				bo = { filetype = "snacks_notif" },
			},
			notification_history = {
				border = true,
				zindex = 100,
				width = 0.6,
				height = 0.6,
				minimal = false,
				title = " Notification History ",
				title_pos = "center",
				ft = "markdown",
				bo = { filetype = "snacks_notif_history", modifiable = false },
				wo = { winhighlight = "Normal:SnacksNotifierHistory" },
				keys = { q = "close" },
			},
			scratch = {
				width = 100,
				height = 30,
				bo = { buftype = "", buflisted = false, bufhidden = "hide", swapfile = false },
				minimal = false,
				noautocmd = false,
				-- position = "right",
				zindex = 20,
				wo = { winhighlight = "NormalFloat:Normal" },
				footer_keys = true,
				border = true,
			},
			split = {
				position = "bottom",
				height = 0.4,
				width = 0.4,
			},
			terminal = {
				terminal = "/usr/bin/bash", -- 默认终端为 pwsh
				stack = true,
				relative = "editor",
				border = "rounded",
				position = "bottom", -- float
				backdrop = 60,
				height = 0.36,
				width = 1, -- 0.9
				zindex = 50,
			},
			zen = {
				enter = true,
				fixbuf = false,
				minimal = false,
				width = 120,
				height = 0,
				backdrop = { transparent = true, blend = 40 },
				keys = { q = false },
				zindex = 40,
				wo = {
					winhighlight = "NormalFloat:Normal",
				},
				w = {
					snacks_main = true,
				},
			},
			zoom_indicator = {
				text = "▍ zoom  󰊓  ",
				minimal = true,
				enter = false,
				focusable = false,
				height = 1,
				row = 0,
				col = -1,
				backdrop = false,
			},
		},
		terminal = {
			enabled = true,
			--nil,
			--{ cmd = "/usr/bin/bash" },
			win = { style = "terminal" },
		},
		toggle = {
			enabled = true,
			map = vim.keymap.set, -- keymap.set function to use
			which_key = true, -- integrate with which-key to show enabled/disabled icons and colors
			notify = true, -- show a notification when toggling
			-- icons for enabled/disabled states
			icon = {
				enabled = " ",
				disabled = " ",
			},
			-- colors for enabled/disabled states
			color = {
				enabled = "green",
				disabled = "yellow",
			},
			wk_desc = {
				enabled = "Disable ",
				disabled = "Enable ",
			},
		},
		win = {
			enabled = true,
			show = true,
			fixbuf = true,
			relative = "editor",
			position = "float",
			minimal = true,
			wo = {
				winhighlight = "Normal:SnacksNormal,NormalNC:SnacksNormalNC,WinBar:SnacksWinBar,WinBarNC:SnacksWinBarNC,FloatTitle:SnacksTitle,FloatFooter:SnacksFooter,WinSeparator:SnacksWinSeparator",
			},
			bo = {},
			title_pos = "center",
			keys = {
				q = "close",
			},
			footer_pos = "center",
			footer_keys = false,
		},
		words = {
			enabled = true,
			debounce = 200, -- time in ms to wait before updating
			notify_jump = false, -- show a notification when jumping
			notify_end = true, -- show a notification when reaching the end
			foldopen = true, -- open folds after jumping
			jumplist = true, -- set jump point before jumping
			modes = { "n", "i", "c" }, -- modes to show references
			filter = function(buf) -- what buffers to enable `snacks.words`
				return vim.g.snacks_words ~= false and vim.b[buf].snacks_words ~= false
			end,
		},
		zen = {
			enabled = true,
			-- You can add any `Snacks.toggle` id here.
			-- Toggle state is restored when the window is closed.
			-- Toggle config options are NOT merged.
			---@type table<string, boolean>
			toggles = {
				dim = true,
				git_signs = false,
				mini_diff_signs = false,
				-- diagnostics = false,
				-- inlay_hints = false,
			},
			center = true, -- center the window
			show = {
				statusline = false, -- can only be shown when using the global statusline
				tabline = false,
			},
			win = { style = "zen" },
			--- Callback when the window is opened.
			--on_open = function(win) end,
			--- Callback when the window is closed.
			--on_close = function(win) end,
			--- Options for the `Snacks.zen.zoom()`
			zoom = {
				toggles = {},
				center = false,
				show = { statusline = true, tabline = true },
				win = {
					backdrop = false,
					width = 0, -- full width
				},
			},
		},
	},
	keys = {
		{
			"<leader>bD",
			function()
				require("snacks").bufdelete()
			end,
			desc = "[Snacks] Delete buffer",
		},
		{
			"<leader>gB",
			function()
				require("snacks").git.blame_line()
			end,
			desc = "[Snacks] Git blame line",
		},
		-- {
		-- 	"<leader>gB",
		-- 	function()
		-- 		require("snacks").gitbrowse()
		-- 	end,
		-- 	desc = "[Snacks] Git browse",
		-- },
		-- notifications
		{
			"<leader>sn",
			function()
				require("snacks").picker.notifications()
			end,
			desc = "[Snacks] Notification history",
		},
		-- {
		-- 	"<leader>sl",
		-- 	function()
		-- 		require("snacks").notifier.show_history()
		-- 	end,
		-- 	desc = "[Snacks] Notification history",
		-- },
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
				require("snacks").picker.help({ layout = "dropdown" })
			end,
			desc = "[Snacks] Find Help",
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
			"<leader>scd",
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
		-- zen mode
		{
			"<leader>zm",
			function()
				require("snacks").zen()
			end,
			desc = "[Snacks] Zen Mode",
			mode = { "n" },
		},
		-- dim
		{
			"<leader>dm",
			function()
				require("snacks").dim.enable()
			end,
			desc = "[Snacks] Dim Mode",
		},
		{
			"<leader>dM",
			function()
				require("snacks").dim.disable()
			end,
			desc = "[Snacks] Dim Mode Close",
		},
		--scratch
		{
			"<leader>ss",
			function()
				require("snacks").scratch()
			end,
			desc = "[Snacks] Toggle Scratch Buffer",
		},
		{
			"<leader>sS",
			function()
				require("snacks").scratch.select()
			end,
			desc = "[Snacks] Select Scratch Buffer",
		},
		-- gh
		-- {
		--     "<leader>gh",
		--     function ()
		--         require("snacks").picker.gh_issue()
		--     end,
		--     desc = "[Snacks] GitHub Cli"
		-- },
	},
}
