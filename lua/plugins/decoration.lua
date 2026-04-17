return {
	{
		-- git标注
		"lewis6991/gitsigns.nvim",
		event = "BufReadPost",
		opts = {
			signcolumn = true,
			signs_staged_enable = true,
			numhl = true, --行号高亮
			linehl = false, --行高亮
			word_diff = false,
			watch_gitdir = {
				follow_files = true,
			},
			auto_attach = true,
			attach_to_untracked = true,
			current_line_blame = true, -- Toggle with `:Gitsigns toggle_current_line_blame`
			current_line_blame_opts = {
				virt_text = true,
				virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
				delay = 1000,
				ignore_whitespace = false,
				virt_text_priority = 100,
				use_focus = true,
			},
			current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
			sign_priority = 6,
			update_debounce = 100,
			status_formatter = nil, -- Use default
			max_file_length = 40000, -- Disable if file is longer than this (in lines)
			preview_config = {
				style = "minimal",
				relative = "cursor",
				row = 0,
				col = 1,
				border = "rounded",
			},
			signs = {
				add = { text = "┃" }, -- ┃+
				change = { text = "┃" }, -- ┃~
				delete = { text = "┃" }, -- _-
				topdelete = { text = "┃" }, -- ‾_
				changedelete = { text = "┃" }, -- ~~
				untracked = { text = "┆" }, -- ┆|
			},
			signs_staged = {
				add = { text = "┃" },
				change = { text = "┃" },
				delete = { text = ">" },
				topdelete = { text = ">" },
				changedelete = { text = "┃" },
			},
		},
		config = function(_, opts)
			require("gitsigns").setup(opts)
			-- require("scrollbar.handlers.gitsigns").setup()
		end,
	},
	{
		-- 彩虹缩进
		"lukas-reineke/indent-blankline.nvim",
		event = { "BufReadPost", "BufNewFile" },
		main = "ibl",
		opts = {},
		config = function()
			local highlight = {
				"RainbowRed",
				"RainbowYellow",
				"RainbowBlue",
				"RainbowOrange",
				"RainbowGreen",
				"RainbowViolet",
				"RainbowCyan",
			}
			-- create the highlight groups in the highlight setup hook, so they are reset
			-- every time the colorscheme changes
			require("ibl.hooks").register(require("ibl.hooks").type.HIGHLIGHT_SETUP, function()
				vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#E06C75" }) -- #E06C75
				vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" }) --#E5C07B
				vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#61AFEF" }) -- #61AFEF
				vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" }) -- #D19A66
				vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#98C379" }) -- #98C379
				vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" }) -- #C678DD
				vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#56B6C2" }) -- #56B6C2
			end)
			require("ibl").setup({ indent = { highlight = highlight } })
		end,
	},
	{
		-- markdown文件预览
		--install with yarn or npm
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		build = "cd app && yarn install",
		init = function()
			vim.g.mkdp_filetypes = { "markdown" }
			--vim.g.mkdp_browser = "C:/Program Files/Google/Chrome/Application/chrome.exe"
			vim.g.mkdp_auto_start = 0 -- 进入markdown文件时自动打开预览
			vim.g.mkdp_auto_close = 1 -- 离开markdown缓冲区时自动关闭预览
			vim.g.mkdp_refresh_slow = 1 -- 设置为1时只有保存时刷新预览
			vim.g.mkdp_command_for_global = 0 -- 允许在非markdown缓冲区使用命令
			vim.g.mkdp_open_to_the_world = 0 -- 设置为1时允许外部网络访问预览页面
			vim.g.mkdp_open_ip = "" -- 自定义打开预览页面的IP
			vim.g.mkdp_port = "" -- 自定义端口 (默认随机)
			vim.g.mkdp_page_title = "${name}" -- 预览页面标题
			vim.g.mkdp_theme = "dark" -- 预览主题 (dark/light)
			-- markdown预览主题css配置文件绝对路径: /home/ltianlong123/path/to/file/markdown.css
			vim.g.mkdp_markdown_css = "~/.config/markdown_hl/github-dark.css"

			-- markdown高亮主题css配置文件绝对路径: /home/ltianlong123/path/to/file/highlight.css
			vim.g.mkdp_highlight_css = ""
		end,
		ft = { "markdown" },
	},
	{
		-- neovide:图形化neovim
		"neovide/neovide",
		lazy = true,
		--event = "VeryLazy",
		opts = {},
		config = function()
			----- 常规设计
			-- 字体
			-- JetBrainsMono Nerd Font:h12  !!!!!
			-- FiraMono Nerd Font:h12  !!!!
			-- Hack Nerd Font Mono:h12  !!!!
			vim.o.guifont = "JetBrainsMono Nerd Font:h12:b" --:b(bold) :i(italic)
			--Test Gamma and Contrast
			vim.g.neovide_text_gamma = 1.0
			vim.g.neovide_text_contrast = 1.0
			-- 没有空闲
			vim.g.neovide_no_idle = true
			-- 退出需要确认
			vim.g.neovide_confirm_quit = true
			-- 是否全屏
			vim.g.neovide_fullscreem = false
			-- 记住之前窗口大小
			vim.g.neovide_remember_window_size = true
			----- 光标动画
			-- 光标动画长度设置
			vim.g.neovide_cursor_animation_length = 0.140 -- 0.150
			-- 光标短动画长度设置
			vim.g.neovide_cursor_short_animation_length = 0.02 -- 0.004
			-- 光标动画轨迹大小
			vim.g.neovide_cursor_trail_size = 0.7 -- 0.0~1.0:数值越大轨迹越长
			-- 光标动画抗锯齿
			vim.g.neovide_cursor_antialiasing = false -- false:禁用
			-- 光标动画显示
			-- 输入模式
			vim.g.neovide_cursor_animate_in_insert_mode = true -- true:显示
			-- 命令行模式
			vim.g.neovide_cursor_animate_command_line = true -- true:显示
			-- 未聚焦时光标轮廓宽度
			vim.g.neovide_cursor_unfocused_outline_width = 0.125 -- 建议小于0.5/0:光标不可见
			-- 光标轨迹尾部动画类型
			-- "": 无尾迹动画
			-- "railgun": 轨道炮(低延迟，短尾迹)
			-- "torpedo": 鱼雷(高延迟，长尾迹)
			-- "pixiedust": 精灵尘(低延迟，细小尾迹)
			-- "sonicboom": 音爆(圆形填充，仅输入模式)
			-- "ripple": 脉冲(圆形轮廓，仅输入模式)
			-- "wireframe": 线框(方形轮廓，仅输入模式)
			vim.g.neovide_cursor_vfx_mode = "railgun"
			-- 尾迹粒子透明度
			vim.g.neovide_cursor_vfx_opacity = 160.0 -- 0.0~200.0
			-- 粒子动画时间
			vim.g.neovide_cursor_vfx_particle_lifetime = 0.8 -- 存在时间
			vim.g.neovide_cursor_vfx_particle_highlight_lifetime = 0.2 -- 高光存在时间
			-- 粒子密度
			vim.g.neovide_cursor_vfx_particle_density = 0.7 -- 0.7
			-- 粒子速度(像素/秒)
			vim.g.neovide_cursor_vfx_particle_speed = 6.0
			-- raligun模式下粒子设置
			-- 粒子之间相互作用程度
			vim.g.neovide_cursor_vfx_particle_phase = 0.5 --1.5; 越高，粒子相互作用程度越大
			-- 粒子旋转速度
			vim.g.neovide_cursor_vfx_particle_curl = 0.8 --1.0 数值越大，粒子实际移动和看起来的粒子数量越少
			------ 背景设计
			-- 设置透明背景
			local alpha = function()
				return string.format("%x", math.floor((255 * vim.g.neovide_opacity) or 0.9))
			end
			vim.g.neovide_opacity = 0.9
			vim.g.neovide_normal_opacity = 0.9
			vim.g.neovide_background_color = "#0f1117" .. alpha()
			-- 背景主题
			vim.g.neovide_theme = "dark" -- light,dark,auto
			-- 屏幕刷新率
			vim.g.neovide_refresh_rate = 45 -- 最高60
			-- 空闲时屏幕刷新率
			vim.g.neovide_refresh_rate_idle = 5 -- 最高60
			-- 填充界面与边框之间的空间
			vim.g.neovide_padding_top = 10 -- 5
			vim.g.neovide_padding_bottom = 10 -- 5
			vim.g.neovide_padding_right = 10 -- 5
			vim.g.neovide_padding_left = 10 -- 5
			-- 模糊半径
			vim.g.neovide_floating_blur_amount_x = 2.0
			vim.g.neovide_floating_blur_amount_y = 2.0
			-- 浮动阴影
			vim.g.neovide_floating_shadow = true -- 允许浮动窗口的阴影边框
			vim.g.neovide_floating_z_height = 16 -- 设置虚拟高度
			vim.g.neovide_light_angle_degrees = 45 -- 设置与投射光源的屏幕法线的角度
			vim.g.neovide_light_radius = 5 -- 设置投射光源的半径
			-- 圆角半径
			vim.g.neovide_floating_corner_radius = 0.5 -- 0.0~1.0, 0.0为禁用
			-- 动画时间
			vim.g.neovide_position_animation_length = 0.1 -- 位置动画长度，确定窗口从一个位置到另一个位置所需时间/秒
			vim.g.neovide_scroll_animation_length = 0.2 -- 滚动动画长度/秒
			-- 输入时隐藏鼠标
			vim.g.neovide_hide_mouse_when_typing = true -- true:隐藏/false:显示
			-- 启用分析器
			vim.g.neovide_profiler = false -- true:左上角显示帧率时间图
		end,
	},
	{
		-- 浮动消息框
		"folke/noice.nvim",
		event = "VeryLazy",
		--enable = not vim.g.neovide,
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
		opts = {
			notify = {
				-- Noice can be used as `vim.notify` so you can route any notification like other messages
				-- Notification messages have their level and other properties set.
				-- event is always "notify" and kind can be any log level as a string
				-- The default routes will forward notifications to nvim-notify
				-- Benefit of using Noice for this is the routing and consistent history view
				enabled = false,
				view = "notify",
			},
			popumenu = {
				enabled = false,
			},
			lsp = {
				progress = {
					enabled = true,
					-- Lsp Progress is formatted using the builtins for lsp_progress. See config.format.builtin
					-- See the section on formatting for more details on how to customize.
					format = "lsp_progress",
					format_done = "lsp_progress_done",
					throttle = 1000 / 30, -- frequency to update lsp progress message
					view = "mini",
				},
				-- override markdown rendering so that **cmp** and other plugins use **Treesitter**
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
					["cmp.entry.get_documentation"] = true, -- requires hrsh7th/nvim-cmp
				},
				hover = {
					enabled = true,
					silent = false, -- set to true to not show a message if hover is not available
					view = nil, -- when nil, use defaults from documentation
					opts = {}, -- merged with defaults from documentation
				},
				signature = {
					enabled = true,
					auto_open = {
						enabled = true,
						trigger = true, -- Automatically show signature help when typing a trigger character from the LSP
						luasnip = true, -- Will open signature help when jumping to Luasnip insert nodes
						throttle = 50, -- Debounce lsp signature help request by 50ms
					},
					view = nil, -- when nil, use defaults from documentation
					opts = {}, -- merged with defaults from documentation
				},
				message = {
					-- Messages shown by lsp servers
					enabled = true,
					view = "notify",
					opts = {},
				},
				-- defaults for hover and signature help
				documentation = {
					view = "hover",
					opts = {
						lang = "markdown",
						replace = true,
						render = "plain",
						format = { "{message}" },
						win_options = { concealcursor = "n", conceallevel = 3 },
					},
				},
			},
			markdown = {
				hover = {
					["|(%S-)|"] = vim.cmd.help, -- vim help links
					["%[.-%]%((%S-)%)"] = require("noice.util").open, -- markdown links
				},
				highlights = {
					["|%S-|"] = "@text.reference",
					["@%S+"] = "@parameter",
					["^%s*(Parameters:)"] = "@text.title",
					["^%s*(Return:)"] = "@text.title",
					["^%s*(See also:)"] = "@text.title",
					["{%S-}"] = "@parameter",
				},
			},
			health = {
				checker = true, -- Disable if you don't want health checks to run
			},
			-- you can enable a preset for easier configuration
			presets = {
				bottom_seaarch = false, -- use a classic bottom cmdline for search
				command_palette = true, -- position the cmdline and popupmenu together
				long_message_to_split = true, -- long messages will be sent to a split
				inc_rename = false, -- enables an input dialog for inc-rename.nvim
				lsp_doc_border = true, -- add a border to hover docs and signature help
			},
			routes = {
				{ filter = { event = "msg_show", kind = "search_count" }, opts = { skip = true } },
				{ filter = { event = "msg_show", kind = "" }, opts = { skip = true } },
			},
			-- basic configs
			cmdline = {
				enabled = true, -- enables the Noice cmdline UI
				view = "cmdline_popup", -- view for rendering the cmdline. Change to `cmdline` to get a classic cmdline at the bottom
				opts = {}, -- global options for the cmdline. See section on views
				format = {
					-- conceal: (default=true) This will hide the text in the cmdline that matches the pattern.
					-- view: (default is cmdline view)
					-- opts: any options passed to the view
					-- icon_hl_group: optional hl_group for the icon
					-- title: set to anything or empty string to hide
					cmdline = { pattern = "^:", icon = "", lang = "vim" },
					search_down = { kind = "search", pattern = "^/", icon = " ", lang = "regex" },
					search_up = { kind = "search", pattern = "^%?", icon = " ", lang = "regex" },
					filter = { pattern = "^:%s*!", icon = "$", lang = "bash" },
					lua = { pattern = { "^:%s*lua%s+", "^:%s*lua%s*=%s*", "^:%s*=%s*" }, icon = "", lang = "lua" },
					help = { pattern = "^:%s*he?l?p?%s+", icon = "" },
					input = { view = "cmdline_input", icon = "󰥻 " }, -- Used by input()
					-- lua = false, -- to disable a format, set to `false`
				},
			},
			messages = {
				-- NOTE: If you enable messages, then the cmdline is enabled automatically.
				-- This is a current Neovim limitation.
				enabled = true, -- enables the Noice messages UI
				view = "notify", -- default view for messages
				view_error = "notify", -- view for errors
				view_warn = "notify", -- view for warnings
				view_history = "messages", -- view for :messages
				view_search = "virtualtext", -- view for search count messages. Set to `false` to disable
			},
			popupmenu = {
				enabled = true, -- enables the Noice popupmenu UI
				---@type 'nui'|'cmp'
				backend = "nui", -- backend to use to show regular cmdline completions
				-- Icons for completion item kinds (see defaults at noice.config.icons.kinds)
				kind_icons = {}, -- set to `false` to disable icons
			},
			-- default options for require('noice').redirect
			-- see the section on Command Redirection
			redirect = {
				view = "popup",
				filter = { event = "msg_show" },
			},
			throttle = 1000 / 30, -- how frequently does Noice need to check for ui updates? This has no effect when in blocking mode.
			views = {}, ---@see section on views
			status = {}, --- @see section on statusline components
			format = {}, --- @see section on formatting
			-- You can add any custom commands below that will be available with `:Noice command`
			commands = {
				history = {
					-- options for the message history that you get with `:Noice`
					view = "split",
					opts = { enter = true, format = "details" },
					filter = {
						any = {
							{ event = "notify" },
							{ error = true },
							{ warning = true },
							{ event = "msg_show", kind = { "" } },
							{ event = "lsp", kind = "message" },
						},
					},
				},
				-- :Noice last
				last = {
					view = "popup",
					opts = { enter = true, format = "details" },
					filter = {
						any = {
							{ event = "notify" },
							{ error = true },
							{ warning = true },
							{ event = "msg_show", kind = { "" } },
							{ event = "lsp", kind = "message" },
						},
					},
					filter_opts = { count = 1 },
				},
				-- :Noice errors
				errors = {
					-- options for the message history that you get with `:Noice`
					view = "popup",
					opts = { enter = true, format = "details" },
					filter = { error = true },
					filter_opts = { reverse = true },
				},
				all = {
					-- options for the message history that you get with `:Noice`
					view = "split",
					opts = { enter = true, format = "details" },
					filter = {},
				},
			},
		},
	},
	-- {
	-- 	-- 显示色彩字符串
	-- 	"norcalli/nvim-colorizer.lua",
	-- 	cmd = { "ColorizerToggle", "ColorizerAttachToBuffer" },
	-- 	opts = {
	-- 		"*",
	-- 		-- "css",
	-- 		-- "javascript",
	-- 		-- "javascriptreact",
	-- 		-- "typescript",
	-- 		-- "typescriptreact",
	-- 		-- "html",
	-- 		-- DEFAULT_OPTIONS = {
	-- 		use_default_options = {
	-- 			RGB = true, -- #RGB hex codes
	-- 			RRGGBB = true, -- #RRGGBB hex codes
	-- 			names = true, -- "Name" codes like Blue
	-- 			RRGGBBAA = true, -- #RRGGBBAA hex codes
	-- 			rgb_fn = true, -- CSS rgb() and rgba() functions
	-- 			hsl_fn = true, -- CSS hsl() and hsla() functions
	-- 			css = true, -- Enable all CSS features: rgb_fn, hsl_fn, names, RGB, RRGGBB
	-- 			css_fn = true, -- Enable all CSS *functions*: rgb_fn, hsl_fn
	-- 			-- Available modes: foreground, background
	-- 			mode = "background", -- Set the display mode.
	-- 		},
	-- 	},
	-- 	config = function(_, opts)
	-- 		require("colorizer").setup(opts)
	-- 	end,
	-- },
	{
		-- 显示色彩字符串
		"catgoose/nvim-colorizer.lua",
		event = "BufReadPre",
		opts = {
			filetypes = { "*" }, -- filetypes to highlight, "*" for all
			buftypes = {}, -- buftypes to highlight
			user_commands = true, -- enable user commands (ColorizerToggle, etc.)
			lazy_load = false, -- lazily schedule buffer highlighting
			options = {
				parsers = {
					css = true, -- preset: enables names, hex, rgb, hsl, oklch, css_var
					css_fn = false, -- preset: enables rgb, hsl, oklch
					names = {
						enable = true, -- enable named colors (e.g. "Blue")
						lowercase = false, -- match lowercase names
						camelcase = true, -- match CamelCase names (e.g. "LightBlue")
						uppercase = false, -- match UPPERCASE names
						strip_digits = false, -- ignore names with trailing digits (e.g. "blue3")
						custom = false, -- custom name-to-hex mappings; table|function|false
						extra_word_chars = "-", -- extra chars treated as part of color name
					},
					hex = {
						default = true, -- default value for unset format keys (see above)
						rgb = true, -- #RGB (3-digit)
						rgba = true, -- #RGBA (4-digit)
						rrggbb = true, -- #RRGGBB (6-digit)
						rrggbbaa = true, -- #RRGGBBAA (8-digit)
						hash_aarrggbb = false, -- #AARRGGBB (QML-style, alpha first)
						aarrggbb = true, -- 0xAARRGGBB
						no_hash = false, -- hex without '#' at word boundaries
					},
					rgb = { enable = true }, -- rgb()/rgba() functions
					hsl = { enable = true }, -- hsl()/hsla() functions
					oklch = { enable = false }, -- oklch() function
					hwb = { enable = false }, -- hwb() function (CSS Color Level 4)
					lab = { enable = false }, -- lab() function (CIE Lab)
					lch = { enable = false }, -- lch() function (CIE LCH)
					css_color = { enable = true }, -- color() function (srgb, display-p3, a98-rgb, etc.)
					tailwind = {
						enable = true, -- parse Tailwind color names
						update_names = true, -- feed LSP colors back into name parser (requires both enable + lsp.enable)
						lsp = { -- accepts boolean, true is shortcut for { enable = true, disable_document_color = true }
							enable = true, -- use Tailwind LSP documentColor
							disable_document_color = true, -- auto-disable vim.lsp.document_color on attach
						},
					},
					sass = {
						enable = false, -- parse Sass color variables
						parsers = { css = true }, -- parsers for resolving variable values
						variable_pattern = "^%$([%w_-]+)", -- Lua pattern for variable names
					},
					xterm = { enable = true }, -- xterm 256-color codes (#xNN, \e[38;5;NNNm)
					xcolor = { enable = false }, -- LaTeX xcolor expressions (e.g. red!30)
					hsluv = { enable = false }, -- hsluv()/hsluvu() functions
					css_var_rgb = { enable = false }, -- CSS vars with R,G,B (e.g. --color: 240,198,198)
					css_var = {
						enable = false, -- resolve var(--name) references to their defined color
						parsers = { css = true }, -- parsers for resolving variable values
					},
					custom = {}, -- list of custom parser definitions
				},
				display = {
					mode = "background", -- string or list: "background"|"foreground"|"underline"|"virtualtext"
					background = {
						bright_fg = "#000000", -- text color on bright backgrounds
						dark_fg = "#ffffff", -- text color on dark backgrounds
					},
					virtualtext = {
						char = "■", -- character used for virtualtext
						position = "eol", -- "eol"|"before"|"after"
						hl_mode = "foreground", -- "background"|"foreground"
					},
					priority = {
						default = 150, -- extmark priority for normal highlights
						lsp = 200, -- extmark priority for LSP/Tailwind highlights
					},
					disable_document_color = true, -- true (all LSPs) | false | { lsp_name = true, ... }
				},
				hooks = {
					should_highlight_line = false, -- function(line, bufnr, line_num) -> bool
					should_highlight_color = false, -- function(rgb_hex, parser_name, ctx) -> bool
					transform_color = false, -- function(rgb_hex, ctx) -> string
					on_attach = false, -- function(bufnr, opts)
					on_detach = false, -- function(bufnr)
				},
				always_update = false, -- update highlights even in unfocused buffers
				debounce_ms = 0, -- debounce highlight updates (ms); 0 = no debounce
			},
		},
		config = function(opts)
			require("colorizer").setup(opts)
		end,
	},
	{
		-- 高亮显示搜索文本
		"kevinhwang91/nvim-hlslens",
		event = "BufReadPost",
		opts = {
			nearest_only = true,
		},
		config = function(_, opts)
			require("scrollbar.handlers.search").setup(opts)
			vim.api.nvim_set_hl(0, "HlSearchLens", { link = "CurSearch" })
			vim.api.nvim_set_hl(0, "HlSearchLensNear", { fg = "#CBA6F7" })
			require("hlslens").setup(opts)
		end,
		keys = {
			{
				"n",
				"nzz<Cmd>lua require('hlslens').start()<CR>",
				mode = "n",
				desc = "[Hlslens] Next match",
				noremap = true,
				silent = true,
			},
			{
				"N",
				"Nzz<Cmd>lua require('hlslens').start()<CR>",
				mode = "n",
				desc = "[Hlslens] Previous match",
				noremap = true,
				silent = true,
			},
			{
				"*",
				"*<Cmd>lua require('hlslens').start()<CR>",
				mode = "n",
				desc = "[Hlslens] Next match",
				noremap = true,
				silent = true,
			},
			{
				"#",
				"#<Cmd>lua require('hlslens').start()<CR>",
				mode = "n",
				desc = "[Hlslens] Previous match",
				noremap = true,
				silent = true,
			},
			{
				"g*",
				"g*<Cmd>lua require('hlslens').start()<CR>",
				mode = "n",
				desc = "[Hlslens] Next match",
				noremap = true,
				silent = true,
			},
			{
				"g#",
				"g#<Cmd>lua require('hlslens').start()<CR>",
				mode = "n",
				desc = "[Hlslens] Previous match",
				noremap = true,
				silent = true,
			},
			{
				"//",
				"<Cmd>noh<CR>",
				mode = "n",
				desc = "[Hlslens] Clear highlight",
				noremap = true,
				silent = true,
			},
		},
	},
	{
		-- vim 使用提示
		"tris203/precognition.nvim",
		cmd = "Precognition",
		opts = {
			startVisible = false, --true
			showBlankVirtLine = false, --(default):true
			highlightColor = { link = "Comment" },
			hints = {
				Caret = { text = "lb", prio = 2 }, --^
				Dollar = { text = "le", prio = 1 }, --$
				MatchingPair = { text = "%", prio = 5 },
				Zero = { text = "0", prio = 1 },
				w = { text = "w", prio = 10 },
				b = { text = "b", prio = 9 },
				e = { text = "e", prio = 8 },
				W = { text = "W", prio = 7 },
				B = { text = "B", prio = 6 },
				E = { text = "E", prio = 5 },
			},
		},
	},
	{
		-- 彩虹括号
		"HiPhish/rainbow-delimiters.nvim",
		config = function()
			vim.g.rainbow_delimiters = {
				strategy = {
					[""] = "rainbow-delimiters.strategy.global",
					commonlisp = "rainbow-delimiters.strategy.local",
				},
				query = {
					[""] = "rainbow-delimiters",
					lua = "rainbow-blocks",
					python = "rainbow-delimiters",
				},
				priority = {
					[""] = 100,
					lua = 210,
					python = 240,
				},
				highlight = {
					"RainbowDelimiterRed",
					"RainbowDelimiterYellow",
					"RainbowDelimiterBlue",
					"RainbowDelimiterOrange",
					"RainbowDelimiterGreen",
					"RainbowDelimiterViolet",
					"RainbowDelimiterCyan",
				},
				blacklist = { "markdown" },
			}
		end,
	},
	{
		-- markdown文本显示美化
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown", "Avante" },
		-- event = "BufReadPost",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			enabled = true,
			render_modes = { "n", "c", "t" }, -- vim modes, see: :h mode()
			-- Maximum file size (in MB) that this plugin will attempt to render.
			max_file_size = 10.0,
			-- Milliseconds that must pass before updating marks, updates occur.
			debounce = 100,
			-- Pre configured settings that will attempt to mimic various target user experiences.
			-- Any user provided settings will take precedence.
			-- | obsidian | mimic Obsidian UI                                          |
			-- | lazy     | will attempt to stay up to date with LazyVim configuration |
			-- | none     | does nothing                                               |
			preset = "none",
			-- The level of logs to write to file: vim.fn.stdpath('state') .. '/render-markdown.log'.
			-- Only intended to be used for plugin development / debugging.
			log_level = "error",
			-- Print runtime of main update method.
			-- Only intended to be used for plugin development / debugging.
			log_runtime = false,
			-- Filetypes this plugin will run on.
			file_types = { "markdown" },
			-- Takes buffer as input, if it returns true this plugin will not attach to the buffer
			ignore = function()
				return false
			end,
			-- Additional events that will trigger this plugin's render loop.
			change_events = {},
			injections = {
				-- Out of the box language injections for known filetypes that allow markdown to be interpreted
				-- in specified locations, see :h treesitter-language-injections.
				-- Set enabled to false in order to disable.

				gitcommit = {
					enabled = true,
					query = [[
                ((message) @injection.content
                    (#set! injection.combined)
                    (#set! injection.include-children)
                    (#set! injection.language "markdown"))
            ]],
				},
			},
			patterns = {
				-- Highlight patterns to disable for filetypes, i.e. lines concealed around code blocks
				markdown = {
					disable = true,
					directives = {
						{ id = 17, name = "conceal_lines" },
						{ id = 18, name = "conceal_lines" },
					},
				},
			},
			anti_conceal = {
				-- This enables hiding any added text on the line the cursor is on.
				enabled = true,
				-- Modes to disable anti conceal feature.
				disabled_modes = { "n" }, --false
				-- Number of lines above cursor to show.
				above = 0,
				-- Number of lines below cursor to show.
				below = 0,
				-- Which elements to always show, ignoring anti conceal behavior. Values can either be
				-- booleans to fix the behavior or string lists representing modes where anti conceal
				-- behavior will be ignored. Valid values are:
				--   head_icon, head_background, head_border, code_language, code_background, code_border,
				--   dash, bullet, check_icon, check_scope, quote, table_border, callout, link, sign
				ignore = {
					code_background = true,
					sign = true,
					bullet = true, -- render bullet in insert mode
					head_border = true,
					head_background = true,
				},
			},
			padding = {
				-- Highlight to use when adding whitespace, should match background.
				highlight = "Normal",
			},
			latex = {
				-- Turn on / off latex rendering.
				enabled = true,
				-- Additional modes to render latex.
				render_modes = false,
				-- Executable used to convert latex formula to rendered unicode.
				converter = "latex2text",
				-- Highlight for latex blocks.
				highlight = "RenderMarkdownMath",
				-- Determines where latex formula is rendered relative to block.
				-- | above | above latex block |
				-- | below | below latex block |
				position = "above",
				-- Number of empty lines above latex blocks.
				top_pad = 0,
				-- Number of empty lines below latex blocks.
				bottom_pad = 0,
			},
			on = {
				-- Called when plugin initially attaches to a buffer.
				attach = function() end,
				-- Called before adding marks to the buffer for the first time.
				initial = function() end,
				-- Called after plugin renders a buffer.
				render = function() end,
				-- Called after plugin clears a buffer.
				clear = function() end,
			},
			completions = {
				-- Settings for blink.cmp completions source
				blink = { enabled = false },
				-- Settings for coq_nvim completions source
				coq = { enabled = false },
				-- Settings for in-process language server completions
				lsp = { enabled = false },
				filter = {
					callout = function()
						-- example to exclude obsidian callouts
						-- return value.category ~= 'obsidian'
						return true
					end,
					checkbox = function()
						return true
					end,
				},
			},
			heading = {
				-- Useful context to have when evaluating values.
				-- | level    | the number of '#' in the heading marker         |
				-- | sections | for each level how deeply nested the heading is |

				-- Turn on / off heading icon & background rendering.
				enabled = true,
				-- Additional modes to render headings.
				render_modes = false, --false
				-- Turn on / off atx heading rendering.
				atx = true,
				-- Turn on / off setext heading rendering.
				setext = true,
				-- Turn on / off any sign column related rendering.
				sign = true,
				-- Replaces '#+' of 'atx_h._marker'.
				-- Output is evaluated depending on the type.
				-- | function | `value(context)`              |
				-- | string[] | `cycle(value, context.level)` |
				icons = { " 󰼏 ", " 󰎨 ", " 󰼑 ", " 󰎲 ", " 󰼓 ", " 󰎴 " }, --󰲡 󰲣 󰲥 󰲧 󰲩 󰲫
				-- Determines how icons fill the available space.
				-- | right   | '#'s are concealed and icon is appended to right side                          |
				-- | inline  | '#'s are concealed and icon is inlined on left side                            |
				-- | overlay | icon is left padded with spaces and inserted on left hiding any additional '#' |
				position = "overlay",
				-- Added to the sign column if enabled.
				-- Output is evaluated by `cycle(value, context.level)`.
				signs = { "󰫎 " },
				-- Width of the heading background.
				-- | block | width of the heading text |
				-- | full  | full width of the window  |
				-- Can also be a list of the above values evaluated by `clamp(value, context.level)`.
				width = "full",
				-- Amount of margin to add to the left of headings.
				-- Margin available space is computed after accounting for padding.
				-- If a float < 1 is provided it is treated as a percentage of available window space.
				-- Can also be a list of numbers evaluated by `clamp(value, context.level)`.
				left_margin = 0,
				-- Amount of padding to add to the left of headings.
				-- Output is evaluated using the same logic as 'left_margin'.
				left_pad = 0,
				-- Amount of padding to add to the right of headings when width is 'block'.
				-- Output is evaluated using the same logic as 'left_margin'.
				right_pad = 0,
				-- Minimum width to use for headings when width is 'block'.
				-- Can also be a list of integers evaluated by `clamp(value, context.level)`.
				min_width = 0,
				-- Determines if a border is added above and below headings.
				-- Can also be a list of booleans evaluated by `clamp(value, context.level)`.
				border = true, --false
				-- Always use virtual lines for heading borders instead of attempting to use empty lines.
				border_virtual = false,
				-- Highlight the start of the border using the foreground highlight.
				border_prefix = false,
				-- Used above heading for border.
				above = "▄",
				-- Used below heading for border.
				below = "▀",
				-- Highlight for the heading icon and extends through the entire line.
				-- Output is evaluated by `clamp(value, context.level)`.
				backgrounds = {
					"RenderMarkdownH1Bg",
					"RenderMarkdownH2Bg",
					"RenderMarkdownH3Bg",
					"RenderMarkdownH4Bg",
					"RenderMarkdownH5Bg",
					"RenderMarkdownH6Bg",
				},
				-- Highlight for the heading and sign icons.
				-- Output is evaluated using the same logic as 'backgrounds'.
				foregrounds = {
					"RenderMarkdownH1",
					"RenderMarkdownH2",
					"RenderMarkdownH3",
					"RenderMarkdownH4",
					"RenderMarkdownH5",
					"RenderMarkdownH6",
				},
				-- Define custom heading patterns which allow you to override various properties based on
				-- the contents of a heading.
				-- The key is for healthcheck and to allow users to change its values, value type below.
				-- | pattern    | matched against the heading text @see :h lua-patterns |
				-- | icon       | optional override for the icon                        |
				-- | background | optional override for the background                  |
				-- | foreground | optional override for the foreground                  |
				custom = {},
			},
			paragraph = {
				-- Useful context to have when evaluating values.
				-- | text | text value of the node |

				-- Turn on / off paragraph rendering.
				enabled = true,
				-- Additional modes to render paragraphs.
				render_modes = false,
				-- Amount of margin to add to the left of paragraphs.
				-- If a float < 1 is provided it is treated as a percentage of available window space.
				-- Output is evaluated depending on the type.
				-- | function | `value(context)` |
				-- | number   | `value`          |
				left_margin = 0,
				-- Amount of padding to add to the first line of each paragraph.
				-- Output is evaluated using the same logic as 'left_margin'.
				indent = 0,
				-- Minimum width to use for paragraphs.
				min_width = 0,
			},
			code = {
				-- Turn on / off code block & inline code rendering.
				enabled = true,
				-- Additional modes to render code blocks.
				render_modes = false,
				-- Turn on / off any sign column related rendering.
				sign = false, --true
				-- Determines how code blocks & inline code are rendered.
				-- | none     | disables all rendering                                                    |
				-- | normal   | highlight group to code blocks & inline code, adds padding to code blocks |
				-- | language | language icon to sign column if enabled and icon + name above code blocks |
				-- | full     | normal + language                                                         |
				style = "full",
				-- Determines where language icon is rendered.
				-- | right | right side of code block |
				-- | left  | left side of code block  |
				position = "left",
				-- Amount of padding to add around the language.
				-- If a float < 1 is provided it is treated as a percentage of available window space.
				language_pad = 0,
				-- Whether to include the language icon above code blocks.
				language_icon = true,
				-- Whether to include the language name above code blocks.
				language_name = true,
				-- Whether to include the language info above code blocks.
				language_info = true,
				-- A list of language names for which background highlighting will be disabled.
				-- Likely because that language has background highlights itself.
				-- Use a boolean to make behavior apply to all languages.
				-- Borders above & below blocks will continue to be rendered.
				disable_background = { "diff" },
				-- Width of the code block background.
				-- | block | width of the code block  |
				-- | full  | full width of the window |
				width = "block", --full
				-- Amount of margin to add to the left of code blocks.
				-- If a float < 1 is provided it is treated as a percentage of available window space.
				-- Margin available space is computed after accounting for padding.
				left_margin = 0,
				-- Amount of padding to add to the left of code blocks.
				-- If a float < 1 is provided it is treated as a percentage of available window space.
				left_pad = 1,
				-- Amount of padding to add to the right of code blocks when width is 'block'.
				-- If a float < 1 is provided it is treated as a percentage of available window space.
				right_pad = 1,
				-- Minimum width to use for code blocks when width is 'block'.
				min_width = 95, --0
				-- Determines how the top / bottom of code block are rendered.
				-- | none  | do not render a border                               |
				-- | thick | use the same highlight as the code body              |
				-- | thin  | when lines are empty overlay the above & below icons |
				-- | hide  | conceal lines unless language name or icon is added  |
				border = "thin", --hide
				-- Used above code blocks to fill remaining space around language.
				language_border = "█",
				-- Added to the left of language.
				language_left = "",
				-- Added to the right of language.
				language_right = "",
				-- Used above code blocks for thin border.
				above = "▄",
				-- Used below code blocks for thin border.
				below = "▀",
				-- Icon to add to the left of inline code.
				inline_left = "",
				-- Icon to add to the right of inline code.
				inline_right = "",
				-- Padding to add to the left & right of inline code.
				inline_pad = 0,
				-- Highlight for code blocks.
				highlight = "RenderMarkdownCode",
				-- Highlight for code info section, after the language.
				highlight_info = "RenderMarkdownCodeInfo",
				-- Highlight for language, overrides icon provider value.
				highlight_language = nil,
				-- Highlight for border, use false to add no highlight.
				highlight_border = "RenderMarkdownCodeBorder",
				-- Highlight for language, used if icon provider does not have a value.
				highlight_fallback = "RenderMarkdownCodeFallback",
				-- Highlight for inline code.
				highlight_inline = "RenderMarkdownCodeInfo", --RenderMarkdownCodeInline
			},
			dash = {
				-- Turn on / off thematic break rendering.
				enabled = true,
				-- Additional modes to render dash.
				render_modes = false,
				-- Replaces '---'|'***'|'___'|'* * *' of 'thematic_break'.
				-- The icon gets repeated across the window's width.
				icon = "─",
				-- Width of the generated line.
				-- | <number> | a hard coded width value |
				-- | full     | full width of the window |
				-- If a float < 1 is provided it is treated as a percentage of available window space.
				width = "full",
				-- Amount of margin to add to the left of dash.
				-- If a float < 1 is provided it is treated as a percentage of available window space.
				left_margin = 0,
				-- Highlight for the whole line generated from the icon.
				highlight = "RenderMarkdownDash",
			},
			document = {
				-- Turn on / off document rendering.
				enabled = true,
				-- Additional modes to render document.
				render_modes = false,
				-- Ability to conceal arbitrary ranges of text based on lua patterns, @see :h lua-patterns.
				-- Relies entirely on user to set patterns that handle their edge cases.
				conceal = {
					-- Matched ranges will be concealed using character level conceal.
					char_patterns = {},
					-- Matched ranges will be concealed using line level conceal.
					line_patterns = {},
				},
			},
			bullet = {
				-- Useful context to have when evaluating values.
				-- | level | how deeply nested the list is, 1-indexed          |
				-- | index | how far down the item is at that level, 1-indexed |
				-- | value | text value of the marker node                     |

				-- Turn on / off list bullet rendering
				enabled = true,
				-- Additional modes to render list bullets
				render_modes = false,
				-- Replaces '-'|'+'|'*' of 'list_item'.
				-- If the item is a 'checkbox' a conceal is used to hide the bullet instead.
				-- Output is evaluated depending on the type.
				-- | function   | `value(context)`                                    |
				-- | string     | `value`                                             |
				-- | string[]   | `cycle(value, context.level)`                       |
				-- | string[][] | `clamp(cycle(value, context.level), context.index)` |
				icons = { "●", "○", "◆", "◇" },
				-- Replaces 'n.'|'n)' of 'list_item'.
				-- Output is evaluated using the same logic as 'icons'.
				ordered_icons = function(ctx)
					local value = vim.trim(ctx.value)
					local index = tonumber(value:sub(1, #value - 1))
					return ("%d."):format(index > 1 and index or ctx.index)
				end,
				-- Padding to add to the left of bullet point.
				-- Output is evaluated depending on the type.
				-- | function | `value(context)` |
				-- | integer  | `value`          |
				left_pad = 0,
				-- Padding to add to the right of bullet point.
				-- Output is evaluated using the same logic as 'left_pad'.
				right_pad = 0,
				-- Highlight for the bullet icon.
				-- Output is evaluated using the same logic as 'icons'.
				highlight = "RenderMarkdownBullet",
				-- Highlight for item associated with the bullet point.
				-- Output is evaluated using the same logic as 'icons'.
				scope_highlight = {},
			},
			checkbox = {
				-- Checkboxes are a special instance of a 'list_item' that start with a 'shortcut_link'.
				-- There are two special states for unchecked & checked defined in the markdown grammar.

				-- Turn on / off checkbox state rendering.
				enabled = true,
				-- Additional modes to render checkboxes.
				render_modes = false,
				-- Render the bullet point before the checkbox.
				bullet = false,
				-- Padding to add to the right of checkboxes.
				right_pad = 1,
				unchecked = {
					-- Replaces '[ ]' of 'task_list_marker_unchecked'.
					icon = "󰄱 ",
					-- Highlight for the unchecked icon.
					highlight = "RenderMarkdownChecked", --RenderMarkdownUnchecked
					-- Highlight for item associated with unchecked checkbox.
					scope_highlight = "RenderMarkdownCodeFallback", --nil
				},
				checked = {
					-- Replaces '[x]' of 'task_list_marker_checked'.
					icon = "󰱒 ",
					-- Highlight for the checked icon.
					highlight = "RenderMarkdownUnchecked",
					-- Highlight for item associated with checked checkbox.
					scope_highlight = "RenderMarkdownUnchecked", --nil
				},
				-- Define custom checkbox states, more involved, not part of the markdown grammar.
				-- As a result this requires neovim >= 0.10.0 since it relies on 'inline' extmarks.
				-- The key is for healthcheck and to allow users to change its values, value type below.
				-- | raw             | matched against the raw text of a 'shortcut_link'           |
				-- | rendered        | replaces the 'raw' value when rendering                     |
				-- | highlight       | highlight for the 'rendered' icon                           |
				-- | scope_highlight | optional highlight for item associated with custom checkbox |
				-- stylua: ignore   --scope_highlight = nil
				custom = {
					todo = {
						raw = "[-]",
						rendered = "󰥔 ",
						highlight = "RenderMarkdownTodo",
						scope_highlight = "RenderMarkdownInfo",
					},
				},
			},
			quote = {
				-- Turn on / off block quote & callout rendering.
				enabled = true,
				-- Additional modes to render quotes.
				render_modes = false,
				-- Replaces '>' of 'block_quote'.
				icon = "▋",
				-- Whether to repeat icon on wrapped lines. Requires neovim >= 0.10. This will obscure text
				-- if incorrectly configured with :h 'showbreak', :h 'breakindent' and :h 'breakindentopt'.
				-- A combination of these that is likely to work follows.
				-- | showbreak      | '  ' (2 spaces)   |
				-- | breakindent    | true              |
				-- | breakindentopt | '' (empty string) |
				-- These are not validated by this plugin. If you want to avoid adding these to your main
				-- configuration then set them in win_options for this plugin.
				repeat_linebreak = false,
				-- Highlight for the quote icon.
				-- If a list is provided output is evaluated by `cycle(value, level)`.
				highlight = {
					"RenderMarkdownQuote1",
					"RenderMarkdownQuote2",
					"RenderMarkdownQuote3",
					"RenderMarkdownQuote4",
					"RenderMarkdownQuote5",
					"RenderMarkdownQuote6",
				},
			},
			pipe_table = {
				-- Turn on / off pipe table rendering.
				enabled = true,
				-- Additional modes to render pipe tables.
				render_modes = false,
				-- Pre configured settings largely for setting table border easier.
				-- | heavy  | use thicker border characters     |
				-- | double | use double line border characters |
				-- | round  | use round border corners          |
				-- | none   | does nothing                      |
				preset = "none",
				-- Determines how the table as a whole is rendered.
				-- | none   | disables all rendering                                                  |
				-- | normal | applies the 'cell' style rendering to each row of the table             |
				-- | full   | normal + a top & bottom line that fill out the table when lengths match |
				style = "full",
				-- Determines how individual cells of a table are rendered.
				-- | overlay | writes completely over the table, removing conceal behavior and highlights |
				-- | raw     | replaces only the '|' characters in each row, leaving the cells unmodified |
				-- | padded  | raw + cells are padded to maximum visual width for each column             |
				-- | trimmed | padded except empty space is subtracted from visual width calculation      |
				cell = "padded",
				-- Amount of space to put between cell contents and border.
				padding = 1,
				-- Minimum column width to use for padded or trimmed cell.
				min_width = 0,
                -- Characters used to replace table border.
                -- Correspond to top(3), delimiter(3), bottom(3), vertical, & horizontal.
                -- stylua: ignore
                -- border = {
                --     '┌', '┬', '┐',
                --     '├', '┼', '┤',
                --     '└', '┴', '┘',
                --     '│', '─',
                -- },
                border = {
                '╭', '┬', '╮',
                '├', '┼', '┤',
                '╰', '┴', '╯',
                '│', '─',
                },
				-- Always use virtual lines for table borders instead of attempting to use empty lines.
				-- Will be automatically enabled if indentation module is enabled.
				border_virtual = false,
				-- Gets placed in delimiter row for each column, position is based on alignment.
				alignment_indicator = "━",
				-- Highlight for table heading, delimiter, and the line above.
				head = "RenderMarkdownTableHead",
				-- Highlight for everything else, main table rows and the line below.
				row = "RenderMarkdownTableRow",
				-- Highlight for inline padding used to add back concealed space.
				filler = "RenderMarkdownTableFill",
			},
			callout = {
				-- Callouts are a special instance of a 'block_quote' that start with a 'shortcut_link'.
				-- The key is for healthcheck and to allow users to change its values, value type below.
				-- | raw        | matched against the raw text of a 'shortcut_link', case insensitive |
				-- | rendered   | replaces the 'raw' value when rendering                             |
				-- | highlight  | highlight for the 'rendered' text and quote markers                 |
				-- | quote_icon | optional override for quote.icon value for individual callout       |
				-- | category   | optional metadata useful for filtering                              |

				note = {
					raw = "[!NOTE]",
					rendered = "󰋽 Note",
					highlight = "RenderMarkdownInfo",
					category = "github",
				},
				tip = {
					raw = "[!TIP]",
					rendered = "󰌶 Tip",
					highlight = "RenderMarkdownSuccess",
					category = "github",
				},
				important = {
					raw = "[!IMPORTANT]",
					rendered = "󰅾 Important",
					highlight = "RenderMarkdownHint",
					category = "github",
				},
				warning = {
					raw = "[!WARNING]",
					rendered = "󰀪 Warning",
					highlight = "RenderMarkdownWarn",
					category = "github",
				},
				caution = {
					raw = "[!CAUTION]",
					rendered = "󰳦 Caution",
					highlight = "RenderMarkdownError",
					category = "github",
				},
				-- Obsidian: https://help.obsidian.md/Editing+and+formatting/Callouts
				abstract = {
					raw = "[!ABSTRACT]",
					rendered = "󰨸 Abstract",
					highlight = "RenderMarkdownInfo",
					category = "obsidian",
				},
				summary = {
					raw = "[!SUMMARY]",
					rendered = "󰨸 Summary",
					highlight = "RenderMarkdownInfo",
					category = "obsidian",
				},
				tldr = {
					raw = "[!TLDR]",
					rendered = "󰨸 Tldr",
					highlight = "RenderMarkdownInfo",
					category = "obsidian",
				},
				info = {
					raw = "[!INFO]",
					rendered = "󰋽 Info",
					highlight = "RenderMarkdownInfo",
					category = "obsidian",
				},
				todo = {
					raw = "[!TODO]",
					rendered = "󰗡 Todo",
					highlight = "RenderMarkdownInfo",
					category = "obsidian",
				},
				hint = {
					raw = "[!HINT]",
					rendered = "󰌶 Hint",
					highlight = "RenderMarkdownSuccess",
					category = "obsidian",
				},
				success = {
					raw = "[!SUCCESS]",
					rendered = "󰄬 Success",
					highlight = "RenderMarkdownSuccess",
					category = "obsidian",
				},
				check = {
					raw = "[!CHECK]",
					rendered = "󰄬 Check",
					highlight = "RenderMarkdownSuccess",
					category = "obsidian",
				},
				done = {
					raw = "[!DONE]",
					rendered = "󰄬 Done",
					highlight = "RenderMarkdownSuccess",
					category = "obsidian",
				},
				question = {
					raw = "[!QUESTION]",
					rendered = "󰘥 Question",
					highlight = "RenderMarkdownWarn",
					category = "obsidian",
				},
				help = {
					raw = "[!HELP]",
					rendered = "󰘥 Help",
					highlight = "RenderMarkdownWarn",
					category = "obsidian",
				},
				faq = { raw = "[!FAQ]", rendered = "󰘥 Faq", highlight = "RenderMarkdownWarn", category = "obsidian" },
				attention = {
					raw = "[!ATTENTION]",
					rendered = "󰀪 Attention",
					highlight = "RenderMarkdownWarn",
					category = "obsidian",
				},
				failure = {
					raw = "[!FAILURE]",
					rendered = "󰅖 Failure",
					highlight = "RenderMarkdownError",
					category = "obsidian",
				},
				fail = {
					raw = "[!FAIL]",
					rendered = "󰅖 Fail",
					highlight = "RenderMarkdownError",
					category = "obsidian",
				},
				missing = {
					raw = "[!MISSING]",
					rendered = "󰅖 Missing",
					highlight = "RenderMarkdownError",
					category = "obsidian",
				},
				danger = {
					raw = "[!DANGER]",
					rendered = "󱐌 Danger",
					highlight = "RenderMarkdownError",
					category = "obsidian",
				},
				error = {
					raw = "[!ERROR]",
					rendered = "󱐌 Error",
					highlight = "RenderMarkdownError",
					category = "obsidian",
				},
				bug = {
					raw = "[!BUG]",
					rendered = "󰨰 Bug",
					highlight = "RenderMarkdownError",
					category = "obsidian",
				},
				example = {
					raw = "[!EXAMPLE]",
					rendered = "󰉹 Example",
					highlight = "RenderMarkdownHint",
					category = "obsidian",
				},
				quote = {
					raw = "[!QUOTE]",
					rendered = "󱆨 Quote",
					highlight = "RenderMarkdownQuote",
					category = "obsidian",
				},
				cite = {
					raw = "[!CITE]",
					rendered = "󱆨 Cite",
					highlight = "RenderMarkdownQuote",
					category = "obsidian",
				},
			},
			link = {
				-- Turn on / off inline link icon rendering.
				enabled = true,
				-- Additional modes to render links.
				render_modes = false,
				-- How to handle footnote links, start with a '^'.
				footnote = {
					-- Turn on / off footnote rendering.
					enabled = true,
					-- Replace value with superscript equivalent.
					superscript = true,
					-- Added before link content.
					prefix = "",
					-- Added after link content.
					suffix = "",
				},
				-- Inlined with 'image' elements.
				image = "󰥶 ",
				-- Inlined with 'email_autolink' elements.
				email = "󰀓 ",
				-- Fallback icon for 'inline_link' and 'uri_autolink' elements.
				hyperlink = "󰌹 ",
				-- Applies to the inlined icon as a fallback.
				highlight = "RenderMarkdownLink",
				-- Applies to WikiLink elements.
				wiki = {
					icon = "󱗖 ",
					body = function()
						return nil
					end,
					highlight = "RenderMarkdownWikiLink",
				},
				-- Define custom destination patterns so icons can quickly inform you of what a link
				-- contains. Applies to 'inline_link', 'uri_autolink', and wikilink nodes. When multiple
				-- patterns match a link the one with the longer pattern is used.
				-- The key is for healthcheck and to allow users to change its values, value type below.
				-- | pattern   | matched against the destination text                            |
				-- | icon      | gets inlined before the link text                               |
				-- | kind      | optional determines how pattern is checked                      |
				-- |           | pattern | @see :h lua-patterns, is the default if not set       |
				-- |           | suffix  | @see :h vim.endswith()                                |
				-- | priority  | optional used when multiple match, uses pattern length if empty |
				-- | highlight | optional highlight for 'icon', uses fallback highlight if empty |
				custom = {
					web = { pattern = "^http", icon = "󰖟 " },
					github = { pattern = "github%.com", icon = "󰊤 " },
					gitlab = { pattern = "gitlab%.com", icon = "󰮠 " },
					google = { pattern = "google%.com", icon = "󰊭 " },
					neovim = { pattern = "neovim%.io", icon = " " },
					wikipedia = { pattern = "wikipedia%.org", icon = "󰖬 " },
					youtube = { pattern = "youtube%.com", icon = "󰗃 " },
				},
			},
			sign = {
				-- Turn on / off sign rendering.
				enabled = true,
				-- Applies to background of sign text.
				highlight = "RenderMarkdownSign",
			},
			inline_highlight = {
				-- Mimics Obsidian inline highlights when content is surrounded by double equals.
				-- The equals on both ends are concealed and the inner content is highlighted.

				-- Turn on / off inline highlight rendering.
				enabled = true,
				-- Additional modes to render inline highlights.
				render_modes = false,
				-- Applies to background of surrounded text.
				highlight = "RenderMarkdownInlineHighlight",
			},
			indent = {
				-- Mimic org-indent-mode behavior by indenting everything under a heading based on the
				-- level of the heading. Indenting starts from level 2 headings onward by default.

				-- Turn on / off org-indent-mode.
				enabled = false,
				-- Additional modes to render indents.
				render_modes = false,
				-- Amount of additional padding added for each heading level.
				per_level = 2,
				-- Heading levels <= this value will not be indented.
				-- Use 0 to begin indenting from the very first level.
				skip_level = 1,
				-- Do not indent heading titles, only the body.
				skip_heading = false,
				-- Prefix added when indenting, one per level.
				icon = "▎",
				-- Applied to icon.
				highlight = "RenderMarkdownIndent",
			},
			html = {
				-- Turn on / off all HTML rendering.
				enabled = true,
				-- Additional modes to render HTML.
				render_modes = false,
				comment = {
					-- Turn on / off HTML comment concealing.
					conceal = true,
					-- Optional text to inline before the concealed comment.
					text = nil,
					-- Highlight for the inlined text.
					highlight = "RenderMarkdownHtmlComment",
				},
				-- HTML tags whose start and end will be hidden and icon shown.
				-- The key is matched against the tag name, value type below.
				-- | icon      | gets inlined at the start |
				-- | highlight | highlight for the icon    |
				tag = {},
			},
			win_options = {
				-- Window options to use that change between rendered and raw view.

				-- @see :h 'conceallevel'
				conceallevel = {
					-- Used when not being rendered, get user setting.
					default = vim.o.conceallevel,
					-- Used when being rendered, concealed text is completely hidden.
					rendered = 3,
				},
				-- @see :h 'concealcursor'
				concealcursor = {
					-- Used when not being rendered, get user setting.
					default = vim.o.concealcursor,
					-- Used when being rendered, show concealed text in all modes.
					rendered = "",
				},
			},
			overrides = {
				-- More granular configuration mechanism, allows different aspects of buffers to have their own
				-- behavior. Values default to the top level configuration if no override is provided. Supports
				-- the following fields:
				--   enabled, max_file_size, debounce, render_modes, anti_conceal, padding, heading, paragraph,
				--   code, dash, bullet, checkbox, quote, pipe_table, callout, link, sign, indent, latex, html,
				--   win_options

				-- Override for different buflisted values, @see :h 'buflisted'.
				buflisted = {},
				-- Override for different buftype values, @see :h 'buftype'.
				buftype = {
					nofile = {
						render_modes = true,
						padding = { highlight = "NormalFloat" },
						sign = { enabled = false },
					},
				},
				-- Override for different filetype values, @see :h 'filetype'.
				filetype = {},
			},
			custom_handlers = {
				-- Mapping from treesitter language to user defined handlers.
				-- @see [Custom Handlers](doc/custom-handlers.md)
			},
		},
		config = function(_, opts)
			require("render-markdown").setup(opts)
		end,
	},
	{
		-- 按键可视化
		"nvzone/showkeys",
		cmd = "ShowkeysToggle",
		opts = {
			maxkeys = 6,
		},
	},
	{
		-- todo 高亮
		"folke/todo-comments.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			-- TODO: todo
			-- FIXME: fixme
			-- WARNING: warn
			-- INFO: info
			signs = true, -- show icons in the signs column
			sign_priority = 8, -- sign priority
			-- keywords recognized as todo comments
			keywords = {
				FIX = {
					icon = " ", -- icon used for the sign, and in search results
					color = "error", -- can be a hex color, or a named color (see below)
					alt = { "FIXME", "BUG", "FIXIT", "ISSUE" }, -- a set of other keywords that all map to this FIX keywords
					-- signs = false, -- configure signs for some keywords individually
				},
				TODO = { icon = " ", color = "info" },
				HACK = { icon = " ", color = "warning" },
				WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
				PERF = { icon = " ", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
				NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
				TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
			},
			gui_style = {
				fg = "NONE", -- The gui style to use for the fg highlight group.
				bg = "BOLD", -- The gui style to use for the bg highlight group.
			},
			merge_keywords = true, -- when true, custom keywords will be merged with the defaults
			-- highlighting of the line containing the todo comment
			-- * before: highlights before the keyword (typically comment characters)
			-- * keyword: highlights of the keyword
			-- * after: highlights after the keyword (todo text)
			highlight = {
				multiline = true, -- enable multine todo comments
				multiline_pattern = "^.", -- lua pattern to match the next multiline from the start of the matched keyword
				multiline_context = 10, -- extra lines that will be re-evaluated when changing a line
				before = "", -- "fg" or "bg" or empty
				keyword = "wide", -- "fg", "bg", "wide", "wide_bg", "wide_fg" or empty. (wide and wide_bg is the same as bg, but will also highlight surrounding characters, wide_fg acts accordingly but with fg)
				after = "fg", -- "fg" or "bg" or empty
				pattern = [[.*<(KEYWORDS)\s*:]], -- pattern or table of patterns, used for highlighting (vim regex)
				comments_only = true, -- uses treesitter to match keywords in comments only
				max_line_len = 400, -- ignore lines longer than this
				exclude = {}, -- list of file types to exclude highlighting
			},
			-- list of named colors where we try to extract the guifg from the
			-- list of highlight groups or use the hex color if hl not found as a fallback
			colors = {
				error = { "DiagnosticError", "ErrorMsg", "#DC2626" },
				warning = { "DiagnosticWarn", "WarningMsg", "#FBBF24" },
				info = { "DiagnosticInfo", "#2563EB" },
				hint = { "DiagnosticHint", "#10B981" },
				default = { "Identifier", "#7C3AED" },
				test = { "Identifier", "#FF00FF" },
			},
			search = {
				command = "rg",
				args = {
					"--color=never",
					"--no-heading",
					"--with-filename",
					"--line-number",
					"--column",
				},
				-- regex that will be used to match keywords.
				-- don't replace the (KEYWORDS) placeholder
				pattern = [[\b(KEYWORDS):]], -- ripgrep regex
				-- pattern = [[\b(KEYWORDS)\b]], -- match without the extra colon. You'll likely get false positives
			},
		},
		config = function(opts)
			require("todo-comments").setup(opts)
			vim.keymap.set("n", "]t", function()
				require("todo-comments").jump_next()
			end, { desc = "Next todo comment" })

			vim.keymap.set("n", "[t", function()
				require("todo-comments").jump_prev()
			end, { desc = "Previous todo comment" })

			vim.keymap.set("n", "<leader>tot", "<cmd>TodoTelescope<cr>", { desc = "Previous todo comment" })
		end,
	},
	{
		-- 分割窗口跳转
		"christoomey/vim-tmux-navigator",
		event = "BufReadPost",
		opts = {},
		config = function()
			-- 键绑定
		end,
	},
}
