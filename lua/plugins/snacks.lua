-- snacks插件集合
return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		animate = {
			enabled = false,
			duration = 20, -- ms per step
			easing = "linear",
			fps = 120, -- frames per second. Global setting for all animations
		},
		bigfile = {
			enabled = true,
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
			width = 64, --64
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
					-- {
					-- 	icon = " ",
					-- 	key = "n",
					-- 	desc = "New File",
					-- 	--action = ":enew | startinsert",
					-- 	action = ":enew | lua require('bufferline').setup(opts) require('lualine').setup(opts)",
					-- 	indent = 0,
					-- 	padding = 1,
					-- 	gap = 1,
					-- },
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
					-- {
					-- 	icon = " ",
					-- 	key = "c",
					-- 	desc = "Config",
					-- 	action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
					-- 	indent = 0,
					-- 	padding = 1,
					-- 	gap = 1,
					-- },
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
				header = [[
███╗   ██╗ ███████╗  ██████╗  ██╗   ██╗ ██╗ ███╗   ███╗
████╗  ██║ ██╔════╝ ██╔═══██╗ ██║   ██║ ██║ ████╗ ████║
██╔██╗ ██║ █████╗   ██║   ██║ ██║   ██║ ██║ ██╔████╔██║
██║╚██╗██║ ██╔══╝   ██║   ██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║
██║ ╚████║ ███████╗ ╚██████╔╝  ╚████╔╝  ██║ ██║ ╚═╝ ██║
╚═╝  ╚═══╝ ╚══════╝  ╚═════╝    ╚═══╝   ╚═╝ ╚═╝     ╚═╝]],
				-- 				header = [[
				-- ████████╗██╗ █████╗ ███╗   ██╗ ██╗      ██████╗ ███╗   ██╗ ██████╗
				-- ╚══██╔══╝██║██╔══██╗████╗  ██║ ██║     ██╔═══██╗████╗  ██║██╔════╝
				--    ██║   ██║███████║██╔██╗ ██║ ██║     ██║   ██║██╔██╗ ██║██║  ███╗
				--    ██║   ██║██╔══██║██║╚██╗██║ ██║     ██║   ██║██║╚██╗██║██║   ██║
				--    ██║   ██║██║  ██║██║ ╚████║ ███████╗╚██████╔╝██║ ╚████║╚██████╔╝
				--    ╚═╝   ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝ ╚══════╝ ╚═════╝ ╚═╝  ╚═══╝ ╚═════╝ ]],
				-- 				header = [[
				-- ██████████████████████████████████████████████████████████████████████
				-- @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
				-- @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
				-- ######################################################################
				-- ######################################################################
				-- ######################################################################
				-- ======================================================================
				-- ======================================================================
				-- ======================================================================
				-- ======================================================================
				-- ......................................................................
				-- ......................................................................
				-- ......................................................................
				-- ......................................................................
				-- -                                                                    -
				-- -      ███╗   ██╗ ███████╗  ██████╗  ██╗   ██╗ ██╗ ███╗   ███╗       -
				-- -      ████╗  ██║ ██╔════╝ ██╔═══██╗ ██║   ██║ ██║ ████╗ ████║       -
				-- -      ██╔██╗ ██║ █████╗   ██║   ██║ ██║   ██║ ██║ ██╔████╔██║       -
				-- -      ██║╚██╗██║ ██╔══╝   ██║   ██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║       -
				-- -      ██║ ╚████║ ███████╗ ╚██████╔╝  ╚████╔╝  ██║ ██║ ╚═╝ ██║       -
				-- -      ╚═╝  ╚═══╝ ╚══════╝  ╚═════╝    ╚═══╝   ╚═╝ ╚═╝     ╚═╝       -
				-- -                                                                    -
				-- ......................................................................
				-- ......................................................................
				-- ......................................................................
				-- ......................................................................
				-- ======================================================================
				-- ======================================================================
				-- ======================================================================
				-- ======================================================================
				-- ######################################################################
				-- ######################################################################
				-- ######################################################################
				-- @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
				-- @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
				-- ██████████████████████████████████████████████████████████████████████
				-- ]],
			},
			sections = {
				{
					pane = 1,
					{ section = "header" },
					{ section = "keys", gap = 1, padding = 1, indent = 0 },
					{
						icon = " ",
						title = "Projects",
						section = "projects",
						indent = 2,
						padding = { 1, 1 },
						height = 5,
					},
					{ section = "startup", padding = { 2, 0 } },
					-- {
					-- 	section = "terminal",
					-- 	cmd = "fortune",
					-- 	random = 10,
					-- 	indent = 0,
					-- 	padding = 1,
					-- 	height = 2,
					-- },
				},
				-- {
				-- 	pane = 2,
				-- 	--{ section = "header" },
				-- 	{ section = "keys", gap = 1, padding = 1, indent = 0 },
				-- 	-- {
				-- 	-- 	icon = " ",
				-- 	-- 	title = "Recent Files",
				-- 	-- 	section = "recent_files",
				-- 	-- 	indent = 2,
				-- 	-- 	padding = { 1, 1 },
				-- 	-- 	height = 5,
				-- 	-- },
				-- 	{
				-- 		icon = " ",
				-- 		title = "Projects",
				-- 		section = "projects",
				-- 		indent = 2,
				-- 		padding = { 1, 1 },
				-- 		height = 5,
				-- 	},
				-- 	-- {
				-- 	--     section = "terminal",
				-- 	--     cmd = "fortune",
				-- 	--     random = 10,
				-- 	--     indent = 0,
				-- 	--     padding = 1,
				-- 	--     height = 2,
				-- 	-- },
				-- 	{ section = "startup", padding = { 2, 0 } },
				-- },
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
			trash = false, -- Use the system trash when deleting files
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
		image = {
			enabled = true,
			formats = {
				"png",
				"jpg",
				"jpeg",
				"gif",
				"bmp",
				"webp",
				"tiff",
				"heic",
				"avif",
				"mp4",
				"mov",
				"avi",
				"mkv",
				"webm",
				"pdf",
				"icns",
			},
			force = false, -- try displaying the image, even if the terminal does not support it
			doc = {
				-- enable image viewer for documents
				-- a treesitter parser must be available for the enabled languages.
				enabled = true,
				-- render the image inline in the buffer
				-- if your env doesn't support unicode placeholders, this will be disabled
				-- takes precedence over `opts.float` on supported terminals
				inline = true,
				-- render the image in a floating window
				-- only used if `opts.inline` is disabled
				float = true,
				max_width = 60,
				max_height = 60,
				-- Set to `true`, to conceal the image text when rendering inline.
				-- (experimental)
				conceal = function(type)
					-- only conceal math expressions
					return type == "math"
				end,
			},
			img_dirs = { "img", "images", "assets", "static", "public", "media", "attachments" },
			-- window options applied to windows displaying image buffers
			-- an image buffer is a buffer with `filetype=image`
			wo = {
				wrap = false,
				number = false,
				relativenumber = false,
				cursorcolumn = false,
				signcolumn = "no",
				foldcolumn = "0",
				list = false,
				spell = false,
				statuscolumn = "",
			},
			cache = vim.fn.stdpath("cache") .. "/snacks/image",
			debug = {
				request = false,
				convert = false,
				placement = false,
			},
			env = {},
			-- icons used to show where an inline image is located that is
			-- rendered below the text.
			icons = {
				math = "󰪚 ",
				chart = "󰄧 ",
				image = " ",
			},
			convert = {
				notify = false, -- show a notification on error
				mermaid = function()
					local theme = vim.o.background == "light" and "neutral" or "dark"
					return { "-i", "{src}", "-o", "{file}", "-b", "transparent", "-t", theme, "-s", "{scale}" }
				end,
				magick = {
					default = { "{src}[0]", "-scale", "1920x1080>" }, -- default for raster images
					vector = { "-density", 192, "{src}[{page}]" }, -- used by vector images like svg
					math = { "-density", 192, "{src}[{page}]", "-trim" },
					pdf = { "-density", 192, "{src}[{page}]", "-background", "white", "-alpha", "remove", "-trim" },
				},
			},
			math = {
				enabled = true, -- enable math expression rendering
				-- in the templates below, `${header}` comes from any section in your document,
				-- between a start/end header comment. Comment syntax is language-specific.
				-- * start comment: `// snacks: header start`
				-- * end comment:   `// snacks: header end`
				typst = {
					tpl = [[
                    #set page(width: auto, height: auto, margin: (x: 2pt, y: 2pt))
                    #show math.equation.where(block: false): set text(top-edge: "bounds", bottom-edge: "bounds")
                    #set text(size: 12pt, fill: rgb("${color}"))
                    ${header}
                    ${content}]],
				},
				latex = {
					font_size = "Large", -- see https://www.sascha-frank.com/latex-font-size.html
					-- for latex documents, the doc packages are included automatically,
					-- but you can add more packages here. Useful for markdown documents.
					packages = { "amsmath", "amssymb", "amsfonts", "amscd", "mathtools" },
					tpl = [[
                    \documentclass[preview,border=0pt,varwidth,12pt]{standalone}
                    \usepackage{${packages}}
                    \begin{document}
                    ${header}
                    { \${font_size} \selectfont
                    \color[HTML]{${color}}
                    ${content}}
                    \end{document}]],
				},
			},
		},
		input = { enabled = true },
		layout = { enabled = true },
		lazygit = { enabled = false },
		picker = {
			prompt = "  ",
			enabled = true,
			focus = "input",
			show_delay = 5000,
			limit_live = 10000,
			floating = true,
			style = "minimal",
			relative = "editor",
			border = "rounded",
			winblend = 100, --透明度0-100
			matcher = {
				fuzzy = true, -- use fuzzy matching
				smartcase = true, -- use smartcase
				ignorecase = true, -- use ignorecase
				sort_empty = false, -- sort results when the search string is empty
				filename_bonus = true, -- give bonus for matching file names (last part of the path)
				file_pos = true, -- support patterns like `file:line:col` and `file:line`
				-- the bonusses below, possibly require string concatenation and path normalization,
				-- so this can have a performance impact for large lists and increase memory usage
				cwd_bonus = false, -- give bonus for matching files in the cwd
				frecency = false, -- frecency bonus
				history_bonus = false, -- give more weight to chronological order
			},
			sort = {
				-- default sort is by score, text length and index
				fields = { "score:desc", "#text", "idx" },
			},
			formatters = {
				text = {
					ft = nil, ---@type string? filetype for highlighting
				},
				file = {
					filename_first = false, -- display filename before the file path
					--- * left: truncate the beginning of the path
					--- * center: truncate the middle of the path
					--- * right: truncate the end of the path
					---@type "left"|"center"|"right"
					truncate = "center",
					min_width = 40, -- minimum length of the truncated path
					filename_only = false, -- only show the filename
					icon_width = 2, -- width of the icon (in characters)
					git_status_hl = true, -- use the git status highlight group for the filename
				},
				selected = {
					show_always = false, -- only show the selected column when there are multiple selections
					unselected = true, -- use the unselected icon for unselected items
				},
				severity = {
					icons = true, -- show severity icons
					level = false, -- show severity level
					---@type "left"|"right"
					pos = "left", -- position of the diagnostics
				},
			},
			ui_select = true, -- replace `vim.ui.select` with the snacks picker
			previewers = {
				diff = {
					-- fancy: Snacks fancy diff (borders, multi-column line numbers, syntax highlighting)
					-- syntax: Neovim's built-in diff syntax highlighting
					-- terminal: external command (git's pager for git commands, `cmd` for other diffs)
					style = "fancy", ---@type "fancy"|"syntax"|"terminal"
					builtin = false,
					cmd = { "delta" },
					--- window options for the fancy diff preview window
					wo = {
						breakindent = true,
						wrap = true,
						linebreak = true,
						showbreak = "",
					},
				},
				git = {
					args = {}, -- additional arguments passed to the git command. Useful to set pager options usin `-c ...`
					builtin = false,
				},
				file = {
					max_size = 1024 * 1024, -- 1MB
					max_line_length = 500, -- max line length
					ft = nil, ---@type string? filetype for highlighting. Use `nil` for auto detect
				},
				man_pager = nil, ---@type string? MANPAGER env to use for `man` preview
			},
			---@class snacks.picker.jump.Config
			jump = {
				jumplist = true, -- save the current position in the jumplist
				tagstack = false, -- save the current position in the tagstack
				reuse_win = false, -- reuse an existing window if the buffer is already open
				close = true, -- close the picker when jumping/editing to a location (defaults to true)
				match = false, -- jump to the first match position. (useful for `lines`)
			},
			toggles = {
				follow = "f",
				hidden = "h",
				ignored = "i",
				modified = "m",
				regex = { icon = "R", value = false },
			},
			sources = {
				explorer = {
					finder = "explorer",
					sort = { fields = { "sort" } },
					supports_live = true,
					hidden = true,
					ignored = true,
					tree = true,
					watch = true,
					diagnostics = true,
					diagnostics_open = false,
					git_status = true,
					git_status_open = false,
					git_untracked = true,
					follow_file = true,
					focus = "list",
					auto_close = false,
					jump = { close = false },
					layout = { preset = "sidebar", preview = false },
					-- to show the explorer to the right, add the below to
					-- your config under `opts.picker.sources.explorer`
					-- layout = { layout = { position = "right" } },
					formatters = {
						file = { filename_only = true },
						severity = { pos = "right" },
					},
					matcher = { sort_empty = false, fuzzy = false },
					config = function(opts)
						return require("snacks.picker.source.explorer").setup(opts)
					end,
					win = {
						list = {
							keys = {
								["<BS>"] = "explorer_up",
								["o"] = "confirm", -- l;
								["h"] = "explorer_close", -- close directory
								["a"] = "explorer_add",
								["d"] = "explorer_del",
								["r"] = "explorer_rename",
								["c"] = "explorer_copy",
								["m"] = "explorer_move",
								["O"] = "explorer_open", -- open with system application
								["P"] = "toggle_preview",
								["y"] = { "explorer_yank", mode = { "n", "x" } },
								["p"] = "explorer_paste",
								["u"] = "explorer_update",
								["<c-c>"] = "tcd",
								["<leader>/"] = "picker_grep",
								["<c-t>"] = "terminal",
								["."] = "explorer_focus",
								["I"] = "toggle_ignored",
								["H"] = "toggle_hidden",
								["Z"] = "explorer_close_all",
								["]g"] = "explorer_git_next",
								["[g"] = "explorer_git_prev",
								["]d"] = "explorer_diagnostic_next",
								["[d"] = "explorer_diagnostic_prev",
								["]w"] = "explorer_warn_next",
								["[w"] = "explorer_warn_prev",
								["]e"] = "explorer_error_next",
								["[e"] = "explorer_error_prev",
							},
						},
					},
				},
				spelling = {
					layout = {
						preset = "select",
					},
				},
			},
			win = {
				input = {
					keys = {
						-- to close the picker on ESC instead of going to normal mode,
						-- add the following keymap to your config
						-- ["<Esc>"] = { "close", mode = { "n", "i" } },
						["<Tab>"] = { "select_and_next", mode = { "i", "n" } },
						["<S-Tab>"] = { "select_and_prev", mode = { "i", "n" } },
						["<A-Up>"] = { "history_back", mode = { "i", "n" } },
						["<A-Down>"] = { "history_forward", mode = { "i", "n" } },
						["<A-j>"] = { "list_down", mode = { "i", "n" } },
						["<A-k>"] = { "list_up", mode = { "i", "n" } },
						["<A-u>"] = { "list_scroll_up", mode = { "i", "n" } },
						["<A-d>"] = { "list_scrool_down", mode = { "i", "n" } },
						["<C-u>"] = { "preview_scroll_up", mode = { "i", "n" } },
						["<C-d>"] = { "preview_scroll_down", mode = { "i", "n" } },
						["/"] = "toggle_focus",
						["<C-Down>"] = { "history_forward", mode = { "i", "n" } },
						["<C-Up>"] = { "history_back", mode = { "i", "n" } },
						["<C-c>"] = { "cancel", mode = "i" },
						["<C-w>"] = { "<c-s-w>", mode = { "i" }, expr = true, desc = "delete word" },
						["<CR>"] = { "confirm", mode = { "n", "i" } },
						["<Down>"] = { "list_down", mode = { "i", "n" } },
						["<Esc>"] = "cancel",
						["<S-CR>"] = { { "pick_win", "jump" }, mode = { "n", "i" } },
						["<Up>"] = { "list_up", mode = { "i", "n" } },
						["<a-d>"] = { "inspect", mode = { "n", "i" } },
						["<a-f>"] = { "toggle_follow", mode = { "i", "n" } },
						["<a-h>"] = { "toggle_hidden", mode = { "i", "n" } },
						["<a-i>"] = { "toggle_ignored", mode = { "i", "n" } },
						["<a-r>"] = { "toggle_regex", mode = { "i", "n" } },
						["<a-m>"] = { "toggle_maximize", mode = { "i", "n" } },
						["<a-p>"] = { "toggle_preview", mode = { "i", "n" } },
						["<a-w>"] = { "cycle_win", mode = { "i", "n" } },
						["<c-a>"] = { "select_all", mode = { "n", "i" } },
						["<c-b>"] = { "preview_scroll_up", mode = { "i", "n" } },
						["<c-d>"] = { "list_scroll_down", mode = { "i", "n" } },
						["<c-f>"] = { "preview_scroll_down", mode = { "i", "n" } },
						["<c-g>"] = { "toggle_live", mode = { "i", "n" } },
						["<c-j>"] = { "list_down", mode = { "i", "n" } },
						["<c-k>"] = { "list_up", mode = { "i", "n" } },
						["<c-n>"] = { "list_down", mode = { "i", "n" } },
						["<c-p>"] = { "list_up", mode = { "i", "n" } },
						["<c-q>"] = { "qflist", mode = { "i", "n" } },
						["<c-s>"] = { "edit_split", mode = { "i", "n" } },
						["<c-t>"] = { "tab", mode = { "n", "i" } },
						["<c-u>"] = { "list_scroll_up", mode = { "i", "n" } },
						["<c-v>"] = { "edit_vsplit", mode = { "i", "n" } },
						["<c-r>#"] = { "insert_alt", mode = "i" },
						["<c-r>%"] = { "insert_filename", mode = "i" },
						["<c-r><c-a>"] = { "insert_cWORD", mode = "i" },
						["<c-r><c-f>"] = { "insert_file", mode = "i" },
						["<c-r><c-l>"] = { "insert_line", mode = "i" },
						["<c-r><c-p>"] = { "insert_file_full", mode = "i" },
						["<c-r><c-w>"] = { "insert_cword", mode = "i" },
						["<c-w>H"] = "layout_left",
						["<c-w>J"] = "layout_bottom",
						["<c-w>K"] = "layout_top",
						["<c-w>L"] = "layout_right",
						["?"] = "toggle_help_input",
						["G"] = "list_bottom",
						["gg"] = "list_top",
						["j"] = "list_down",
						["k"] = "list_up",
						["q"] = "cancel",
					},
					b = {
						minipairs_disable = true,
					},
				},
				-- result list window
				list = {
					keys = {
						["/"] = "toggle_focus",
						["<2-LeftMouse>"] = "confirm",
						["<CR>"] = "confirm",
						["<Down>"] = "list_down",
						["<Esc>"] = "cancel",
						["<S-CR>"] = { { "pick_win", "jump" } },
						["<S-Tab>"] = { "select_and_prev", mode = { "n", "x" } },
						["<Tab>"] = { "select_and_next", mode = { "n", "x" } },
						["<Up>"] = "list_up",
						["<a-d>"] = "inspect",
						["<a-f>"] = "toggle_follow",
						["<a-h>"] = "toggle_hidden",
						["<a-i>"] = "toggle_ignored",
						["<a-m>"] = "toggle_maximize",
						["<a-p>"] = "toggle_preview",
						["<a-w>"] = "cycle_win",
						["<c-a>"] = "select_all",
						["<c-b>"] = "preview_scroll_up",
						["<c-d>"] = "list_scroll_down",
						["<c-f>"] = "preview_scroll_down",
						["<c-j>"] = "list_down",
						["<c-k>"] = "list_up",
						["<c-n>"] = "list_down",
						["<c-p>"] = "list_up",
						["<c-q>"] = "qflist",
						["<c-g>"] = "print_path",
						["<c-s>"] = "edit_split",
						["<c-t>"] = "tab",
						["<c-u>"] = "list_scroll_up",
						["<c-v>"] = "edit_vsplit",
						["<c-w>H"] = "layout_left",
						["<c-w>J"] = "layout_bottom",
						["<c-w>K"] = "layout_top",
						["<c-w>L"] = "layout_right",
						["?"] = "toggle_help_list",
						["G"] = "list_bottom",
						["gg"] = "list_top",
						["i"] = "focus_input",
						["j"] = "list_down",
						["k"] = "list_up",
						["q"] = "cancel",
						["zb"] = "list_scroll_bottom",
						["zt"] = "list_scroll_top",
						["zz"] = "list_scroll_center",
					},
					wo = {
						conceallevel = 2,
						concealcursor = "nvc",
					},
				},
				-- preview window
				preview = {
					keys = {
						["<Esc>"] = "cancel",
						["q"] = "cancel",
						["i"] = "focus_input",
						["<a-w>"] = "cycle_win",
					},
				},
			},
			---@class snacks.picker.icons
			icons = {
				files = {
					enabled = true, -- show file icons
					dir = "󰉋 ",
					dir_open = "󰝰 ",
					file = "󰈔 ",
				},
				keymaps = {
					nowait = "󰓅 ",
				},
				tree = {
					vertical = "│ ",
					middle = "├╴",
					last = "└╴",
				},
				undo = {
					saved = " ",
				},
				ui = {
					live = "󰐰 ",
					hidden = "h",
					ignored = "i",
					follow = "f",
					selected = "● ",
					unselected = "○ ",
					-- selected = " ",
				},
				git = {
					enabled = true, -- show git icons
					commit = "󰜘 ", -- used by git log
					staged = "●", -- staged changes. always overrides the type icons
					added = "",
					deleted = "",
					ignored = " ",
					modified = "○",
					renamed = "",
					unmerged = " ",
					untracked = "?",
				},
				diagnostics = {
					Error = " ",
					Warn = " ",
					Hint = " ",
					Info = " ",
				},
				lsp = {
					unavailable = "",
					enabled = " ",
					disabled = " ",
					attached = "󰖩 ",
				},
				kinds = {
					Array = " ",
					Boolean = "󰨙 ",
					Class = " ",
					Color = " ",
					Control = " ",
					Collapsed = " ",
					Constant = "󰏿 ",
					Constructor = " ",
					Copilot = " ",
					Enum = " ",
					EnumMember = " ",
					Event = " ",
					Field = " ",
					File = " ",
					Folder = " ",
					Function = "󰊕 ",
					Interface = " ",
					Key = " ",
					Keyword = " ",
					Method = "󰊕 ",
					Module = " ",
					Namespace = "󰦮 ",
					Null = " ",
					Number = "󰎠 ",
					Object = " ",
					Operator = " ",
					Package = " ",
					Property = " ",
					Reference = " ",
					Snippet = "󱄽 ",
					String = " ",
					Struct = "󰆼 ",
					Text = " ",
					TypeParameter = " ",
					Unit = " ",
					Unknown = " ",
					Value = " ",
					Variable = "󰀫 ",
				},
			},
			---@class snacks.picker.db.Config
			db = {
				-- path to the sqlite3 library
				-- If not set, it will try to load the library by name.
				-- On Windows it will download the library from the internet.
				sqlite3_path = nil, ---@type string?
			},
			---@class snacks.picker.debug
			debug = {
				scores = false, -- show scores in the list
				leaks = false, -- show when pickers don't get garbage collected
				explorer = false, -- show explorer debug info
				files = false, -- show file debug info
				grep = false, -- show file debug info
				proc = false, -- show proc debug info
				extmarks = false, -- show extmarks errors
			},
			layout = {
				cycle = true,
				--preset = "telescope",
				--- Use the default layout or vertical if the window is too narrow
				preset = function()
					return vim.o.columns >= 120 and "default" or "vertical"
				end,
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
				height = 0.45, -- 0.36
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
			"<leader>bd",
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
		-- notifications
		{
			"<leader>sn",
			function()
				require("snacks").picker.notifications()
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
			"<leader>fl",
			function()
				require("snacks").picker.picker_layouts()
			end,
			desc = "[Snacks] Find picker layout",
		},
		{
			"<leader>si",
			function()
				require("snacks").picker.icons()
			end,
			desc = "[Snacks] Find icons",
		},
		{
			"<leader>sm",
			function()
				require("snacks").picker.todo_comments({
					keywords = { "TODO", "FIX", "FIXME", "HACK" },
					layout = "select",
					buffers = true,
				})
			end,
			desc = "[Snacks] Find marks",
		},
		{
			"<leader>sC",
			function()
				require("snacks").picker.files({ cwd = vim.fn.stdpath("config") })
			end,
			desc = "[Snacks] Find config files",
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
			"<leader>zdm",
			function()
				require("snacks").dim.enable()
			end,
			desc = "[Snacks] Dim/Zen Mode",
		},
		{
			"<leader>zdM",
			function()
				require("snacks").dim.disable()
			end,
			desc = "[Snacks] Dim/Zen Mode Close",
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
		{
			"<leader>e",
			function()
				require("snacks").explorer()
			end,
			desc = "[Snacks] Explorer",
		},
	},
}
