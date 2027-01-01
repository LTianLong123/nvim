return {
	{
		-- 标签页
		"akinsho/bufferline.nvim",
		event = "VeryLazy",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
			"lewis6991/gitsigns.nvim",
		},
		opts = {
			options = {
				mode = "buffers", -- set to "tabs" to only show tabpages instead; buffers|tabs
				themable = true, -- allows highlight groups to be overriden i.e. sets highlights as default
				indicator = {
					icon = "┃", -- this should be omitted if indicator style is not 'icon'
					style = "underline", -- underline,icon
				},
				--left_trunc_marker = " ",
				--right_trunc_marker = " ",
				--max_name_length = 18,
				--max_prefix_length = 15, -- prefix used when a buffer is de-duplicated
				tab_size = 28,
				close_command = function(n)
					require("snacks").bufdelete(n)
				end,
				right_mouse_command = function(n)
					require("snacks").bufdelete(n)
				end,
				offsets = {
					-- nvim-tree
					{
						filetype = "NvimTree",
						text = "File Explorer",
						highlight = "Directory",
						text_align = "center", -- center|right
						separator = true,
					},
					-- snacks.explorer
					{
						filetype = "snacks_layout_box",
					},
				},
				color_icons = true,
				--diagnostics = false | "nvim_lsp" | "coc",
				diagnostics = "nvim_lsp",
				-- The diagnostics indicator can be set to nil to keep the buffer name highlight but delete the highlighting
				--diagnostics_indicator = function(count, level, diagnostics_dict, context)
				--return "("..count..")"
				--end,
				diagnostics_indicator = function(_, _, diagnostics_dict, _)
					local indicator = " "
					for level, number in pairs(diagnostics_dict) do
						local symbol
						if level == "error" then
							symbol = "" -- else:
						elseif level == "warning" then
							symbol = "" -- else: 
						else
							symbol = "" -- else: 󰋼
						end
						indicator = indicator .. number .. symbol .. " "
					end
					return indicator
				end,
			},
		},
		config = function(_, opts)
			require("bufferline").setup(opts)
		end,
	},
	{
		-- 界面顶部文件路径、变量、函数引导
		"Bekaboo/dropbar.nvim",
		event = "VeryLazy",
		dependencies = {
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
		},
		config = function()
			local dropbar_api = require("dropbar.api")
			vim.keymap.set("n", "<Leader>;", dropbar_api.pick, { desc = "Pick symbols in winbar" })
			vim.keymap.set("n", "[;", dropbar_api.goto_context_start, { desc = "Go to start of current context" })
			vim.keymap.set("n", "];", dropbar_api.select_next_context, { desc = "Select next context" })
		end,
	},
	{
		-- 底部状态栏
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		event = "VeryLazy",
		opts = function()
			-- 根据环境动态设置主题
			-- neivide: github_dark_default; duskfox
			--local theme = vim.g.neovide and "duskfox" or "tokyonight" -- tokyonight, duskfox, catppuccin, vaporwave
			return {
				options = {
					theme = "auto", -- tokyonight, github_dark, gk_default, gk_dimmed,
					component_separators = { left = "", right = "" },
					section_separators = { left = "", right = "" },
				},
				extensions = { "nvim-tree" },
				sections = {
					lualine_a = {
						"mode",
					},
					lualine_b = { "branch", "diff", "diagnostics" },
					lualine_c = { "filename" },
					lualine_x = {
						"filesize", -- 文件大小
						"encoding", -- 编码类型
					},
					lualine_y = {
						"fileformat",
						"filetype", -- 文件类型
						--"%L:%l:%c",
						"progress",
					},
					lualine_z = {
						-- 自定义时间
						-- function()
						-- 	return os.date(" %H:%M")
						-- end,
						"%L:%l:%c",
					},
				},
			}
		end,
		config = function(_, opts)
			-- 显示宏命令记录
			local function show_macro_recording()
				local recording_register = vim.fn.reg_recording()
				if recording_register == "" then
					return ""
				else
					return " " .. recording_register
				end
			end
			local function none_show_macro_recording()
				local recording_register = vim.fn.reg_recording()
				if recording_register == "" then
					return " "
				else
					return ""
				end
			end
			local macro_recording = {
				show_macro_recording,
				color = { fg = "#333333", bg = "#ed8796" },
				separator = { left = "", right = "" },
				padding = 0,
			}
			local none_macro_recording = {
				none_show_macro_recording,
				color = { fg = "#a4da95" },
				padding = 0,
			}
			table.insert(opts.sections.lualine_x, 1, macro_recording)
			table.insert(opts.sections.lualine_x, 1, none_macro_recording)
			require("lualine").setup(opts)
		end,
	},
	{
		-- 浮动窗口显示文件列表
		"echasnovski/mini.files",
		version = "*",
		event = "VeryLazy",
		opts = {
			-- No need to copy this inside `setup()`. Will be used automatically.
			-- Customization of shown content
			content = {
				-- Predicate for which file system entries to show
				filter = nil,
				-- What prefix to show to the left of file system entry
				prefix = nil,
				-- In which order to show file system entries
				sort = nil,
			},
			-- Module mappings created only inside explorer.
			-- Use `''` (empty string) to not create one.
			mappings = {
				close = "q",
				go_in = "l",
				go_in_plus = "L",
				go_out = "h",
				go_out_plus = "H",
				mark_goto = "'",
				mark_set = "m",
				reset = "<BS>",
				reveal_cwd = "@",
				show_help = "g?",
				synchronize = "=",
				trim_left = "<",
				trim_right = ">",
			},
			-- General options
			options = {
				-- Whether to delete permanently or move into module-specific trash
				permanent_delete = true,
				-- Whether to use for editing directories
				use_as_default_explorer = true,
			},
			-- Customization of explorer windows
			windows = {
				-- Maximum number of windows to show side by side
				max_number = math.huge,
				-- Whether to show preview of file/directory under cursor
				preview = true,
				-- Width of focused window
				width_focus = 50,
				-- Width of non-focused window
				width_nofocus = 15,
				-- Width of preview window
				width_preview = 72, -- 25
			},
		},
		config = function(_, opts)
			require("mini.files").setup(opts)
		end,
	},
	{
		-- 滚动条
		"petertriho/nvim-scrollbar",
		-- lazy = false,
		event = "VeryLazy",
		dependencies = {
			{ "lewis6991/gitsigns.nvim", opts = {} },
		},
		opts = {
			set_highlights = true,
			exclude = {
				buftypes = { "terminal" },
				filetypes = {
					"blink-cmp-menu",
					"dropbar_menu",
					"dropbar_menu_fzf",
					"DressingInput",
					"cmp_docs",
					"cmp_menu",
					"noice",
					"prompt",
					"TelescopePrompt",
				},
				unfocusable = true,
				when = false,
			},
			providers = {
				cursor = true,
				diagnostic = true,
				search = true,
				marks = true,
				gitsigns = true,
				mini_diff = false,
				signify = false,
				-- treesitter = true, -- minimap only
			},
			marks = {
				-- Cursor: •  ▁ ▂ ▃ ▄ ▅ ▆ ▇ █
				Cursor = { text = { "▄" }, priority = 0, highlight = "Normal" },
				Mark = { text = {}, priority = 1, highlight = "Special" },
				Search = { text = { "-", "=" }, priority = 1, highlight = "Search" },
				Error = { text = { "-", "=" }, priority = 2, highlight = "DiagnosticVirtualTextError" },
				Warn = { text = { "-", "=" }, priority = 3, highlight = "DiagnosticVirtualTextWarn" },
				Info = { text = { "-", "=" }, priority = 4, highlight = "DiagnosticVirtualTextInfo" },
				Hint = { text = { "-", "=" }, priority = 5, highlight = "DiagnosticVirtualTextHint" },
				Misc = { text = { "-", "=" }, priority = 6, highlight = "Normal" },
				-- GitAdd: ┃ +
				GitAdd = { text = { "+" }, priority = 7, highlight = "GitSignsAdd" },
				-- GitChange: ┃ *
				GitChange = { text = { "*" }, priority = 7, highlight = "GitSignsChange" },
				-- GitDelete: ▁ ~
				GitDelete = { text = { "~" }, priority = 7, highlight = "GitSignsDelete" },
				MiniDiffAdd = { text = { "┃" }, priority = 7, highlight = "MiniDiffSignAdd" },
				MiniDiffChange = { text = { "┃" }, priority = 7, highlight = "MiniDiffSignChange" },
				MiniDiffDelete = { text = { "▁" }, priority = 7, highlight = "MiniDiffSignDelete" },
			},
			scrollbar = {
				-- 1. Global options
				enabled = true,
				show = true,
				visibility = "all", -- all or active
				autohide = false, -- true or { delay_ms = 1000 }
				max_lines = false,
				floats = false, -- true or table: Floats
				jump = {
					labels = "asdfghjklqwertyuiopzxcvbnm",
					offset = 0,
				},
				peek = {
					labels = "asdfghjklqwertyuiopzxcvbnm",
					offset = 0,
				},
				hover = false,
				throttle_ms = 16,
				-- events = {},  -- See Events
				events = {
					"BufEnter",
					"BufWinEnter",
					"WinEnter",
					"TabEnter",
					"TermEnter",
					"CmdwinLeave",
					"CursorMoved",
					"CursorMovedI",
					"TextChanged",
					"TextChangedI",
					"TextChangedP",
					"TextChangedT",
					"WinScrolled",
					"WinResized",
					"VimResized",
					"OptionSet",
					"ColorScheme",
					"WinClosed",
					"BufWipeout",
					"TabClosed",
				},

				-- 2. Appearance options
				-- preset: "vscode", "zed", *"intellij", !"minimal", !"review", !"search", "navigate", "gvim", "eclipse", "sublime", "emacs", "xcode", nil
				preset = "intellij",
				profiles = {
					{
						match = { filetypes = { "markdown", "text" } },
						preset = "intellij",
						mouse = true,
					},
				},
				unit = "line", -- line or screenline
				hide_on_cursor = true,
				hide_if_all_visible = false,
				mouse = false,
			},
			minimap = {
				enabled = false,
				-- preset: vscode, zed, minimal, overview, compact, blocks, sublime, xcode
				preset = "zed",
				-- encoding: braille, block
				encoding = "braille",
				-- scale: fit, fixed(equal to 1), [1...]
				scale = "fit",
				-- column_per_dot: [1...]
				columns_per_dot = 4,
			},
		},
		options = function(opts)
			require("scrollbar").setup(opts)
		end,
	},
	{
		-- 显示文件树
		"nvim-tree/nvim-tree.lua",
		cmd = "NvimTreeToggle",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			actions = {
				open_file = {
					quit_on_open = true,
					window_picker = {
						enable = true,
					},
				},
			},
			diagnostics = {
				enable = true,
				show_on_dirs = true,
				icons = {
					hint = "",
					info = "",
					warning = "",
					error = "",
				},
			},
			filters = {
				dotfiles = true,
				custom = { "^.git$" },
			},
			git = {
				enable = true,
			},
			renderer = {
				group_empty = true,
				icons = {
					glyphs = {
						folder = {
							arrow_closed = "",
							arrow_open = "",
						},
					},
				},
			},
			sort = {
				sorter = "case_sensitive",
			},
			update_focused_file = {
				enable = true,
				update_cwd = true,
			},
			view = {
				side = "left",
				width = 45,
			},
		},
	},
	{
		-- 代码层级显示
		"hedyhli/outline.nvim",
		cmd = { "Outline", "OutlineOpen" },
		opts = {
			outline_window = {
				position = "right",
				-- The default split commands used are 'topleft vs' and 'botright vs'
				-- depending on `position`. You can change this by providing your own
				-- `split_command`.
				-- `position` will not be considered if `split_command` is non-nil.
				-- This should be a valid vim command used for opening the split for the
				-- outline window. Eg, 'rightbelow vsplit'.
				-- Width can be included (with will override the width setting below):
				-- Eg, `topleft 20vsp` to prevent a flash of windows when resizing.
				split_command = nil,
				-- Percentage or integer of columns
				width = 25,
				-- Whether width is relative to the total width of nvim
				-- When relative_width = true, this means take 25% of the total
				-- screen width for outline window.
				relative_width = true,
				-- Auto close the outline window if goto_location is triggered and not for
				-- peek_location
				auto_close = false,
				-- Automatically scroll to the location in code when navigating outline window.
				auto_jump = false,
				-- boolean or integer for milliseconds duration to apply a temporary highlight
				-- when jumping. false to disable.
				jump_highlight_duration = 300,
				-- Whether to center the cursor line vertically in the screen when
				-- jumping/focusing. Executes zz.
				center_on_jump = true,
				-- Vim options for the outline window
				show_numbers = false,
				show_relative_numbers = false,
				wrap = false,
				-- true/false/'focus_in_outline'/'focus_in_code'.
				-- The last two means only show cursorline when the focus is in outline/code.
				-- 'focus_in_outline' can be used if the outline_items.auto_set_cursor
				-- operations are too distracting due to visual contrast caused by cursorline.
				show_cursorline = true,
				-- Enable this only if you enabled cursorline so your cursor color can
				-- blend with the cursorline, in effect, as if your cursor is hidden
				-- in the outline window.
				-- This makes your line of cursor have the same color as if the cursor
				-- wasn't focused on the outline window.
				-- This feature is experimental.
				hide_cursor = false,
				-- Whether to auto-focus on the outline window when it is opened.
				-- Set to false to *always* retain focus on your previous buffer when opening
				-- outline.
				-- If you enable this you can still use bangs in :Outline! or :OutlineOpen! to
				-- retain focus on your code. If this is false, retaining focus will be
				-- enforced for :Outline/:OutlineOpen and you will not be able to have the
				-- other behaviour.
				focus_on_open = true,
				-- Winhighlight option for outline window.
				-- See :help 'winhl'
				-- To change background color to "CustomHl" for example, use "Normal:CustomHl".
				winhl = "",
				-- Message displayed when there are no providers avialable.
				no_provider_message = "No supported provider...",
			},
			outline_items = {
				-- Show extra details with the symbols (lsp dependent) as virtual next
				show_symbol_details = true,
				-- Show corresponding line numbers of each symbol on the left column as
				-- virtual text, for quick navigation when not focused on outline.
				-- Why? See this comment:
				-- https://github.com/simrat39/symbols-outline.nvim/issues/212#issuecomment-1793503563
				show_symbol_lineno = false,
				-- Whether to highlight the currently hovered symbol and all direct parents
				highlight_hovered_item = true,
				-- Whether to automatically set cursor location in outline to match
				-- location in code when focus is in code. If disabled you can use
				-- `:OutlineFollow[!]` from any window or `<C-g>` from outline window to
				-- trigger this manually.
				auto_set_cursor = true,
				-- Autocmd events to automatically trigger these operations.
				auto_update_events = {
					-- Includes both setting of cursor and highlighting of hovered item.
					-- The above two options are respected.
					-- This can be triggered manually through `follow_cursor` lua API,
					-- :OutlineFollow command, or <C-g>.
					follow = { "CursorMoved" },
					-- Re-request symbols from the provider.
					-- This can be triggered manually through `refresh_outline` lua API, or
					-- :OutlineRefresh command.
					items = { "InsertLeave", "WinEnter", "BufEnter", "BufWinEnter", "TabEnter", "BufWritePost" },
				},
			},
			-- Options for outline guides which help show tree hierarchy of symbols
			guides = {
				enabled = true,
				markers = {
					-- It is recommended for bottom and middle markers to use the same number
					-- of characters to align all child nodes vertically.
					bottom = "└",
					middle = "├",
					vertical = "│",
				},
			},
			symbol_folding = {
				-- Depth past which nodes will be folded by default. Set to false to unfold all on open.
				autofold_depth = false, -- 1
				-- When to auto unfold nodes
				auto_unfold = {
					-- Auto unfold currently hovered symbol
					hovered = true,
					-- Auto fold when the root level only has this many nodes.
					-- Set true for 1 node, false for 0.
					only = true,
				},
				markers = { "", "" },
			},
			preview_window = {
				-- Automatically open preview of code location when navigating outline window
				auto_preview = false,
				-- Automatically open hover_symbol when opening preview (see keymaps for
				-- hover_symbol).
				-- If you disable this you can still open hover_symbol using your keymap
				-- below.
				open_hover_on_preview = false,
				width = 50, -- Percentage or integer of columns
				min_width = 50, -- Minimum number of columns
				-- Whether width is relative to the total width of nvim.
				-- When relative_width = true, this means take 50% of the total
				-- screen width for preview window, ensure the result width is at least 50
				-- characters wide.
				relative_width = true,
				height = 50, -- Percentage or integer of lines
				min_height = 10, -- Minimum number of lines
				-- Similar to relative_width, except the height is relative to the outline
				-- window's height.
				relative_height = true,
				-- Border option for floating preview window.
				-- Options include: single/double/rounded/solid/shadow or an array of border
				-- characters.
				-- See :help nvim_open_win() and search for "border" option.
				border = "single",
				-- winhl options for the preview window, see ':h winhl'
				winhl = "NormalFloat:",
				-- Pseudo-transparency of the preview window, see ':h winblend'
				winblend = 0,
				-- Experimental feature that let's you edit the source content live
				-- in the preview window. Like VS Code's "peek editor".
				live = false,
			},
			-- These keymaps can be a string or a table for multiple keys.
			-- Set to `{}` to disable. (Using 'nil' will fallback to default keys)
			keymaps = {
				show_help = "?",
				close = { "<Esc>", "q" },
				-- Jump to symbol under cursor.
				-- It can auto close the outline window when triggered, see
				-- 'auto_close' option above.
				goto_location = "<Cr>",
				-- Jump to symbol under cursor but keep focus on outline window.
				peek_location = "o",
				-- Visit location in code and close outline immediately
				goto_and_close = "<S-Cr>",
				-- Change cursor position of outline window to match current location in code.
				-- 'Opposite' of goto/peek_location.
				restore_location = "<C-g>",
				-- Open LSP/provider-dependent symbol hover information
				hover_symbol = "<C-space>",
				-- Preview location code of the symbol under cursor
				toggle_preview = "K",
				rename_symbol = "r",
				code_actions = "a",
				-- These fold actions are collapsing tree nodes, not code folding
				fold = "h",
				unfold = "l",
				fold_toggle = "<Tab>",
				-- Toggle folds for all nodes.
				-- If at least one node is folded, this action will fold all nodes.
				-- If all nodes are folded, this action will unfold all nodes.
				fold_toggle_all = "<S-Tab>",
				fold_all = "W",
				unfold_all = "E",
				fold_reset = "R",
				-- Move down/up by one line and peek_location immediately.
				-- You can also use outline_window.auto_jump=true to do this for any
				-- j/k/<down>/<up>.
				down_and_jump = "<C-j>",
				up_and_jump = "<C-k>",
			},
			providers = {
				priority = { "lsp", "coc", "markdown", "norg", "man" },
				-- Configuration for each provider (3rd party providers are supported)
				lsp = {
					-- Lsp client names to ignore
					blacklist_clients = {},
				},
				markdown = {
					-- List of supported ft's to use the markdown provider
					filetypes = { "markdown" },
				},
			},
			symbols = {
				-- Filter by kinds (string) for symbols in the outline.
				-- Possible kinds are the Keys in the icons table below.
				-- A filter list is a string[] with an optional exclude (boolean) field.
				-- The symbols.filter option takes either a filter list or ft:filterList
				-- key-value pairs.
				-- Put  exclude=true  in the string list to filter by excluding the list of
				-- kinds instead.
				-- Include all except String and Constant:
				--   filter = { 'String', 'Constant', exclude = true }
				-- Only include Package, Module, and Function:
				--   filter = { 'Package', 'Module', 'Function' }
				-- See more examples below.
				filter = nil,

				-- You can use a custom function that returns the icon for each symbol kind.
				-- This function takes a kind (string) as parameter and should return an
				-- icon as string.
				---@returns string|boolean The icon string to display, such as "f", or `false`
				---                        to fallback to `icon_source`.
				icon_fetcher = nil,
				-- 3rd party source for fetching icons. This is used as a fallback if
				-- icon_fetcher returned an empty string.
				-- Currently supported values: 'lspkind'
				icon_source = nil,
				-- The next fallback if both icon_fetcher and icon_source has failed, is
				-- the custom mapping of icons specified below. The icons table is also
				-- needed for specifying hl group.
				icons = {
					File = { icon = "󰈔", hl = "Identifier" },
					Module = { icon = "󰆧", hl = "Include" },
					Namespace = { icon = "󰅪", hl = "Include" },
					Package = { icon = "󰏗", hl = "Include" },
					Class = { icon = "𝓒", hl = "Type" },
					Method = { icon = "ƒ", hl = "Function" },
					Property = { icon = "", hl = "Identifier" },
					Field = { icon = "󰆨", hl = "Identifier" },
					Constructor = { icon = "", hl = "Special" },
					Enum = { icon = "ℰ", hl = "Type" },
					Interface = { icon = "󰜰", hl = "Type" },
					Function = { icon = "", hl = "Function" },
					Variable = { icon = "", hl = "Constant" },
					Constant = { icon = "", hl = "Constant" },
					String = { icon = "𝓐", hl = "String" },
					Number = { icon = "#", hl = "Number" },
					Boolean = { icon = "⊨", hl = "Boolean" },
					Array = { icon = "󰅪", hl = "Constant" },
					Object = { icon = "⦿", hl = "Type" },
					Key = { icon = "🔐", hl = "Type" },
					Null = { icon = "NULL", hl = "Type" },
					EnumMember = { icon = "", hl = "Identifier" },
					Struct = { icon = "𝓢", hl = "Structure" },
					Event = { icon = "🗲", hl = "Type" },
					Operator = { icon = "+", hl = "Identifier" },
					TypeParameter = { icon = "𝙏", hl = "Identifier" },
					Component = { icon = "󰅴", hl = "Function" },
					Fragment = { icon = "󰅴", hl = "Constant" },
					TypeAlias = { icon = " ", hl = "Type" },
					Parameter = { icon = " ", hl = "Identifier" },
					StaticMethod = { icon = " ", hl = "Function" },
					Macro = { icon = " ", hl = "Function" },
				},
			},
		},
		config = function(_, opts)
			require("outline").setup(opts)
		end,
		keys = {
			{ "<leader>o", "<Cmd>Outline<CR>", desc = "Toggle Outline" },
		},
	},
	{
		-- 背景透明
		"xiyaowong/transparent.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
		config = function(_, opts)
			require("transparent").setup(opts)
			vim.cmd("TransparentDisable")
		end,
	},
}
