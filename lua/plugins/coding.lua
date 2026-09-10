return {
	{
		-- 特殊值切换
		"rmagatti/alternate-toggler",
		enabled = true,
		event = "BufReadPost",
		opts = {
			alternates = {
				["=="] = "!=",
				["true"] = "false",
				["True"] = "False",
				["TRUE"] = "FALSE",
				["yes"] = "no",
				["Yes"] = "No",
				["YES"] = "NO",
				["1"] = "0",
				["<"] = ">",
				['"'] = "'",
				['""'] = "''",
				["+"] = "-",
			},
		},
		config = function(opts)
			require("alternate-toggler").setup(opts)
			vim.keymap.set(
				"n",
				"<leader><space>", -- <space><space>
				"<cmd>lua require('alternate-toggler').toggleAlternate()<CR>",
				{ desc = "[Alt-Toggler] Shift", silent = true }
			)
		end,
	},
	{
		-- markdown子弹笔记辅助
		"bullets-vim/bullets.vim",
		ft = { "markdown" },
	},
	{
		-- 自动注释
		"numToStr/Comment.nvim",
		opts = {},
		event = "InsertEnter",
	},
	{
		-- 自动跳转文本
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = {
			modes = {
				search = {
					enabled = false,
				},
				char = {
					jump_labels = true,
				},
			},
		},
		keys = {
			{
				"<leader>fLs",
				mode = { "n", "x", "o" },
				function()
					require("flash").jump()
				end,
				desc = "[Flash] Jump",
			},
			{
				"<leader>fLS",
				mode = { "n", "x", "o" },
				function()
					require("flash").treesitter()
				end,
				desc = "[Flash] Treesitter",
			},
			{
				"<leader>fLr",
				mode = { "o" },
				function()
					require("flash").remote()
				end,
				desc = "[Flash] Remote",
			},
			{
				"<leader>fLR",
				mode = { "x", "o" },
				function()
					require("flash").treesitter_search()
				end,
				desc = "[Flash] Treesitter Search",
			},
			{
				"<C-S>",
				mode = { "c" },
				function()
					require("flash").toggle()
				end,
				desc = "[Flash] Toggle Search",
			},
		},
	},
	{
		-- markdown链接跳转
		"jghauser/follow-md-links.nvim",
		ft = "markdown", -- 仅在 markdown 文件中加载
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
		},
		config = function()
			vim.keymap.set("n", "<leader>gx", "<cmd>edit #<cr>", { desc = "[MD] Go Back to Link", silent = true })
		end,
	},
	{
		-- 全局字符替换
		"MagicDuck/grug-far.nvim",
		cmd = "GrugFar",
		opts = {},
	},
	{
		-- 光标跳转到指定字符
		"smoka7/hop.nvim",
		cmd = "HopWord",
		opts = {
			hint_position = 1,
			--keys = 'etovxqpdygfblzhckisuran'
		},
	},
	{
		-- neovim使用lazygit
		"kdheepak/lazygit.nvim",
		lazy = true,
		cmd = {
			"LazyGit",
			"LazyGitConfig",
			"LazyGitCurrentFile",
			"LazyGitFilter",
			"LazyGitFilterCurrentFile",
		},
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		keys = {
			{ "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
		},
	},
	{
		-- live server
		"barrett-ruth/live-server.nvim",
		build = "pnpm add -g live-server",
		cmd = { "LiveServerStart", "LiveServerStop" },
		config = true,
		opts = {},
	},
	{
		-- 多光标
		"jake-stewart/multicursor.nvim",
		branch = "1.0",
		lazy = true,
		event = "BufReadPost",
		config = function()
			local mc = require("multicursor-nvim")
			mc.setup()
			local set = vim.keymap.set
			-- Add or skip cursor above/below the main cursor.
			set({ "n", "x" }, "<leader>d<up>", function()
				mc.lineAddCursor(-1)
			end, { desc = "[MultiCur] Add Cursor Above" })
			set({ "n", "x" }, "<leader>d<down>", function()
				mc.lineAddCursor(1)
			end, { desc = "[MultiCur] Add Cursor Below" })
			-- Add or skip adding a new cursor by matching word/selection
			set({ "n", "x" }, "<leader>dn", function()
				mc.matchAddCursor(1)
			end, { desc = "[MultiCur] Move to Next Cursor" })
			set({ "n", "x" }, "<leader>ms", function()
				mc.matchSkipCursor(1)
			end, { desc = "[MultiCur] Skip to Next Context" })
			set({ "n", "x" }, "<leader>dN", function()
				mc.matchAddCursor(-1)
			end, { desc = "[MultiCur] Move to Pre Cursor" })
			set({ "n", "x" }, "<leader>mS", function()
				mc.matchSkipCursor(-1)
			end, { desc = "[MultiCur] Skip to Pre Context" })
			-- Add and remove cursors with control + left click.
			set("n", "<c-leftmouse>", mc.handleMouse)
			set("n", "<c-leftdrag>", mc.handleMouseDrag)
			set("n", "<c-leftrelease>", mc.handleMouseRelease)
			-- Disable and enable cursors.
			set({ "n", "x" }, "<c-q>", mc.toggleCursor)
			-- Mappings defined in a keymap layer only apply when there are
			-- multiple cursors. This lets you have overlapping mappings.
			mc.addKeymapLayer(function(layerSet)
				-- Select a different cursor as the main one.
				layerSet({ "n", "x" }, "<left>", mc.prevCursor)
				layerSet({ "n", "x" }, "<right>", mc.nextCursor)

				-- Delete the main cursor.
				layerSet({ "n", "x" }, "<leader>x", mc.deleteCursor)

				-- Enable and clear cursors using escape.
				layerSet("n", "<esc>", function()
					if not mc.cursorsEnabled() then
						mc.enableCursors()
					else
						mc.clearCursors()
					end
				end)
			end)

			-- Customize how cursors look.
			local hl = vim.api.nvim_set_hl
			hl(0, "MultiCursorCursor", { reverse = true })
			hl(0, "MultiCursorVisual", { link = "Visual" })
			hl(0, "MultiCursorSign", { link = "SignColumn" })
			hl(0, "MultiCursorMatchPreview", { link = "Search" })
			hl(0, "MultiCursorDisabledCursor", { reverse = true })
			hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
			hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
		end,
	},
	{
		-- 自动补全成对字符
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {},
		config = function(_, opts)
			require("nvim-autopairs").setup(opts)
			local npairs = require("nvim-autopairs")
			local Rule = require("nvim-autopairs.rule")
			npairs.setup({
				check_ts = true, -- 启用 treesitter 检查
				enable_check_bracket_line = false, -- 不检查整行
				ignored_next_char = "[%w%.]", -- 忽略后跟字母或数字的情况
			})
			npairs.add_rules({
				-- 输入 $$ 自动配对 $$$$
				Rule("$$", "$$", { "tex", "latex", "markdown" }):with_pair(function()
					--return opts.prev_char:match("%$") == nil
					return true
				end),
				Rule("*", "*", { "markdown" }):with_pair(function()
					return true
				end),
				Rule("==", "==", { "markdown" }):with_pair(function()
					return true
				end),
				Rule("~~", "~~", { "markdown" }):with_pair(function()
					return true
				end),
				Rule("```", "```", { "markdown" }):with_pair(function()
					return true
				end),
				-- 输入 | 自动配对 ||
				Rule("|", "|", { "rust", "python" }):with_move(function()
					return true
				end),
				-- 输入 < 自动补全 <>
				Rule("<", ">", {
					"lua",
					"java",
					"markdown",
					"javascript",
					"html",
					"css",
				}):with_move(function()
					return true
				end),
				-- 1. 输入 / 自动补全 //
				Rule("/*", "*/", { "c", "cpp", "java", "json" }):with_pair(function()
					return true
				end),
			})
		end,
	},
	{
		-- 快速包裹字符
		-- 已禁止
		"kylechui/nvim-surround",
		enabled = false,
		-- event = "InsertEnter",
		opts = {
			-- Defines plugin keymaps
			keymaps = {
				insert = "<C-g>s",
				insert_line = "<C-g>S",
				normal = "ys",
				normal_cur = "yss",
				normal_line = "yS",
				normal_cur_line = "ySS",
				visual = "S",
				visual_line = "gS",
				delete = "ds",
				change = "cs",
				change_line = "cS",
			},
			-- Defines surround keys and behavior
			surrounds = {},
			-- Defines aliases
			aliases = {
				["a"] = ">",
				["b"] = ")",
				["B"] = "}",
				["r"] = "]",
				["q"] = { '"', "'", "`" },
				["s"] = { "}", "]", ")", ">", '"', "'", "`" },
			},
			-- Defines highlight behavior
			highlight = {},
			-- Defines cursor behavior
			move_cursor = {},
			-- Defines line indentation behavior
			indent_lines = function(start, stop)
				local b = vim.bo
				-- Only re-indent the selection if a formatter is set up already
				if
					start < stop and (b.equalprg ~= "" or b.indentexpr ~= "" or b.cindent or b.smartindent or b.lisp)
				then
					vim.cmd(string.format("silent normal! %dG=%dG", start, stop))
				end
			end,
		},
		config = function(_, opts)
			require("nvim-surround").setup(opts)
		end,
		--    Old text                    Command         New text
		--------------------------------------------------------------------------------
		--    surr*ound_words             ysiw)           (surround_words)
		--    *make strings               ys$"            "make strings"
		--    [delete ar*ound me!]        ds]             delete around me!
		--    remove <b>HTML t*ags</b>    dst             remove HTML tags
		--    'change quot*es'            cs'"            "change quotes"
		--    <b>or tag* types</b>        csth1<CR>       <h1>or tag types</h1>
		--    delete(functi*on calls)     dsf             function calls
		-- ysiw+y  使用html标签包裹
	},
	{
		-- 书签管理
		"MattesGroeger/vim-bookmarks",
		event = "BufReadPost",
		config = function()
			vim.cmd([[highlight BookmarkSign ctermbg=NONE ctermfg=160]])
			vim.cmd([[highlight BookmarkLine ctermbg=194 ctermfg=NONE]])
			vim.g.bookmark_sign = ""
			vim.g.bookmark_annotation_sign = "󱖮"
			vim.g.bookmark_highlight_lines = 1
			vim.g.bookmark_save_per_working_dir = 0
			vim.g.bookmark_auto_save = 1
			vim.g.bookmark_manage_per_buffer = 0
			vim.g.bookmark_auto_save_file = "/home/ltianlong123/.vim-bookmarks"
			vim.g.bookmark_show_warning = 0
			vim.g.bookmark_show_toggle_warning = 0
			vim.keymap.set(
				"n",
				"<leader>mm",
				"<cmd>BookmarkToggle<cr>",
				{ desc = "[Bookmarks] Add and Remove", silent = true }
			)
			vim.keymap.set(
				"n",
				"<leader>mi",
				"<cmd>BookmarkAnnotate<cr>",
				{ desc = "[Bookmarks] Add comments", silent = true }
			)
			vim.keymap.set("n", "<leader>mn", "<cmd>BookmarkNext<cr>", { desc = "[Bookmarks] Next", silent = true })
			vim.keymap.set("n", "<leader>mp", "<cmd>BookmarkPrev<cr>", { desc = "[Bookmarks] Prev", silent = true })
			vim.keymap.set(
				"n",
				"<leader>mC",
				"<cmd>BookmarkClear<cr>",
				{ desc = "[Bookmarks] Clear Current File", silent = true }
			)
			vim.keymap.set(
				"n",
				"<leader>mx",
				"<cmd>BookmarkClearAll<cr>",
				{ desc = "[Bookmarks] Clear All", silent = true }
			)
		end,
	},
	{
		-- telescope查看书签
		"tom-anders/telescope-vim-bookmarks.nvim",
		event = "VeryLazy",
		config = function()
			require("telescope").load_extension("vim_bookmarks")
			vim.keymap.set(
				"n",
				"<leader>ma",
				"<cmd>lua require('telescope').extensions.vim_bookmarks.all()<cr>",
				{ desc = "[Telescope] Bookmarks All", silent = true }
			)
			vim.keymap.set(
				"n",
				"<leader>mc",
				"<cmd>lua require('telescope').extensions.vim_bookmarks.current_file()<cr>",
				{ desc = "[Telescope] Bookmarks Current", silent = true }
			)
		end,
	},
	{
		-- 搜索器
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release -DCMAKE_POLICY_VERSION_MINIMUM=3.5 && "
					.. "cmake --build build --config Release && "
					.. "cmake --install build --prefix build",
			},
		},
		cmd = "Telescope",
		opts = {
			defaults = {
				--path_display = { "shorten" },
				winblend = 30, -- 浮动窗口半透明效果
				file_ignore_patterns = {
					".git",
					"lazy-lock.json",
					"node_modules",
					"yarn.lock",
					"schema.gql",
				},
				dynamic_preview_title = true,
				path_display = { "smart" },
			},
			extensions = {
				fzf = {
					fuzzy = true,
					override_generic_sorter = true,
					override_file_sorter = true,
					case_mode = "smart_case",
				},
			},
			layout_config = {
				horizontal = {
					preview_cutoff = 100,
					preview_width = 0.5,
				},
			},
			pickers = {
				find_files = {
					hidden = true,
					theme = "ivy",
				},
			},
		},
		config = function(_, opts)
			local telescope = require("telescope")
			telescope.setup(opts)
			telescope.load_extension("fzf")
		end,
	},
	{
		-- 绑定快捷键提示
		"folke/which-key.nvim",
		-- event = "VeryLazy",
		event = "VimEnter",
		opts = {
			delay = 0,
			--- Mappings are sorted using configured sorters and natural sort of the keys
			--- Available sorters:
			--- * local: buffer-local mappings first
			--- * order: order of the items (Used by plugins like marks / registers)
			--- * group: groups last
			--- * alphanum: alpha-numerical first
			--- * mod: special modifier keys last
			--- * manual: the order the mappings were added
			--- * case: lower-case first
			-- sort = { "desc" },
			layout = {
				width = { min = 20 }, -- min and max width of the columns
				spacing = 3, -- spacing between columns
			},
			keys = {
				scroll_down = "<c-d>", -- binding to scroll down inside the popup
				scroll_up = "<c-u>", -- binding to scroll up inside the popup
			},
			sort = { "local", "order", "group", "alphanum", "mod" },
			present = "helix",
			-- Which-key automatically sets up triggers for your mappings.
			-- But you can disable this and setup the triggers manually.
			-- Check the docs for more info.
			triggers = {
				{ "<leader>", mode = { "n", "v" } },
				{ "<leader>d", mode = { "n", "v" } },
				{ "<leader>f", mode = { "n", "v" } },
				{ "<leader>g", mode = { "n", "v" } },
				{ "z", mode = { "n", "v" } },
			},
			plugins = {
				marks = true, -- shows a list of your marks on ' and `
				registers = true, -- shows your registers on " in NORMAL or <C-r> in INSERT mode
				-- the presets plugin, adds help for a bunch of default keybindings in Neovim
				-- No actual key bindings are created
				spelling = {
					enabled = true, -- enabling this will show WhichKey when pressing z= to select spelling suggestions
					suggestions = 20, -- how many suggestions should be shown in the list?
				},
				presets = {
					operators = true, -- adds help for operators like d, y, ...
					motions = true, -- adds help for motions
					text_objects = true, -- help for text objects triggered after entering an operator
					windows = true, -- default bindings on <c-w>
					nav = true, -- misc bindings to work with windows
					z = true, -- bindings for folds, spelling and others prefixed with z
					g = true, -- bindings for prefixed with g
				},
			},
			win = {
				-- don't allow the popup to overlap with the cursor
				-- no_overlap = true
				title = false,
				title_pos = "center",
				width = 0.6,
				-- width = 1,
				-- height = { min = 4, max = 25 },
				-- col = 0,
				-- row = math.huge,
				-- border = "none",
				zindex = 1000,
				-- Additional vim.wo and vim.bo options
				bo = {},
				wo = {
					-- winblend = 10, -- value between 0-100 0 for fully opaque and 100 for fully transparent
				},
			},
			--- You can add any mappings here, or use `require('which-key').add()` later
			spec = {
				{ "<leader>s", group = "<Snacks>" },
			},
			notify = true,
			replace = {
				key = {
					function(key)
						return require("which-key.view").format(key)
					end,
					-- { "<Space>", "SPC" },
				},
				desc = {
					{ "<Plug>%(?(.*)%)?", "%1" },
					{ "^%+", "" },
					{ "<[cC]md>", "" },
					{ "<[cC][rR]>", "" },
					{ "<[sS]ilent>", "" },
					{ "^lua%s+", "" },
					{ "^call%s+", "" },
					{ "^:%s*", "" },
				},
			},
			icons = {
				breadcrumb = "»", -- symbol used in the command line area that shows your active key combo
				separator = "➜", -- symbol used between a key and it's label
				group = "+", -- symbol prepended to a group
				ellipsis = "…",
				-- set to false to disable all mapping icons,
				-- both those explicitly added in a mapping
				-- and those from rules
				mappings = true,
				-- mappings = vim.g.have_nerd_font,
				--- See `lua/which-key/icons.lua` for more details
				--- Set to `false` to disable keymap icons from rules
				rules = {},
				-- use the highlights from mini.icons
				-- When `false`, it will use `WhichKeyIcon` instead
				colors = true,
				-- used by key format
				-- keys = vim.g.have_nerd_font and {} or {
				keys = {
					-- C = "<C-...> ",
					-- D = "<D-...> ",
					-- M = "<M-...> ",
					-- S = "<S-...> ",
					Up = " ",
					Down = " ",
					Left = " ",
					Right = " ",
					C = "󰘴 ",
					D = "󰘳 ",
					M = "󰘵 ",
					S = "󰘶 ",
					CR = "󰌑 ",
					Esc = "󱊷 ",
					ScrollWheelDown = "󱕐 ",
					ScrollWheelUp = "󱕑 ",
					NL = "󰌑 ",
					BS = "󰁮 ",
					Space = "󱁐 ",
					Tab = " ",
					F1 = "󱊫 ",
					F2 = "󱊬 ",
					F3 = "󱊭 ",
					F4 = "󱊮 ",
					F5 = "󱊯 ",
					F6 = "󱊰 ",
					F7 = "󱊱 ",
					F8 = "󱊲 ",
					F9 = "󱊳 ",
					F10 = "󱊴 ",
					F11 = "󱊵 ",
					F12 = "󱊶 ",
				},
			},
			show_help = true, -- show a help message in the command line for using WhichKey
			show_keys = true, -- show the currently pressed key and its label as a message in the command line
			rules = {
				{ pattern = "Avante", icon = " ", color = "yellow" },
			},
			expand = function(node)
				return not node.desc
			end,
		},
		spec = {
			{ "<leader>a", group = "Avante" },
			{ "<leader>b", group = "Buffers" },
		},
		config = function(_, opts)
			require("which-key").setup(opts)
		end,
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Local Keymaps (which-key)",
			},
		},
	},
}
