return {
	{
		-- tokyonight颜色主题
		"folke/tokyonight.nvim",
		lazy = true,
		opts = {
			style = "moon",
			transparent = true, -- 关键：启用透明背景
			terminal_colors = true,
			lualine_bold = true,
			cache = true,
			styles = {
				sidebars = "transparent", -- 侧边栏透明（如NvimTree）
				floats = "transparent", -- 浮动窗口透明（如LSP提示）
				buffers = "transparent",
				comments = {
					italic = true,
				},
				keywords = {
					italic = true,
					bold = true,
				},
				functions = {
					italic = true,
					bold = true,
				},
			},
		},
		config = function(_, opts)
			if vim.g.neovide then
				require("tokyonight").setup(opts)
				vim.cmd("colorscheme tokyonight-moon")
			else
				require("tokyonight").setup(opts)
				vim.cmd("colorscheme tokyonight-moon")
			end
		end,
	},
	{
		-- catppuccin颜色主题
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		--lazy = true,
		opts = {
			flavour = "auto", -- latte, frappe, macchiato, mocha
			background = { -- :h background
				light = "latte",
				dark = "frappe",
			},
			transparent_background = true, -- disables setting the background color.
			show_end_of_buffer = false, -- shows the '~' characters after the end of buffers
			term_colors = false, -- sets terminal colors (e.g. `g:terminal_color_0`)
			dim_inactive = {
				enabled = false, -- dims the background color of inactive window
				shade = "dark",
				percentage = 0.15, -- percentage of the shade to apply to the inactive window
			},
			no_italic = false, -- Force no italic
			no_bold = false, -- Force no bold
			no_underline = false, -- Force no underline
			styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
				comments = { "italic" }, -- Change the style of comments
				conditionals = { "italic" },
				loops = {},
				functions = { "bold" },
				keywords = { "bold" },
				strings = {},
				variables = {},
				numbers = { "bold" },
				booleans = { "bold" },
				properties = {},
				types = { "italic" },
				operators = {},
				-- miscs = {}, -- Uncomment to turn off hard-coded styles
			},
			color_overrides = {},
			custom_highlights = function(colors)
				return {
					Comment = { fg = colors.overlay0 },
					Text = { fg = colors.text },
					-- TabLineSel = { bg = colors.pink },
					CmpBorder = { fg = colors.surface2 },
					-- Pmenu = { bg = colors.none },
					SnacksDashboardIcon = { fg = colors.sapphire, bold = true },
					Delimiter = { fg = colors.sapphire },
				}
			end,
			auto_integrations = false,
			default_integrations = true,
			integrations = {
				cmp = true,
				dropbar = {
					enabled = true,
					color_mode = false, -- enable color for kind's texts, not just kind's icons
				},
				gitsigns = true,
				mason = true,
				nvimtree = true,
				treesitter = true,
				notify = true,
				noice = true,
				mini = {
					enabled = true,
					indentscope_color = "",
				},
				rainbow_delimiters = true,
				snacks = {
					enabled = true,
					indent_scope_color = "", -- catppuccin color (eg. `lavender`) Default: overlay2
				},
			},
		},
		config = function(_, opts)
			require("catppuccin").setup(opts)
			vim.cmd("colorscheme catppuccin")
		end,
	},
	{
		"challenger-deep-theme/vim",
		enabled = true,
		lazy = true,
		config = function()
			vim.cmd("colorscheme challenger-deep")
		end,
	},
	{
		-- dracula主题
		"Mofiqul/dracula.nvim",
		lazy = true,
		theme = "dracula-soft",
		opts = {
			colors = {
				bg = "#282A36",
				fg = "#F8F8F2",
				selection = "#44475A",
				comment = "#6272A4",
				red = "#FF5555",
				orange = "#FFB86C",
				yellow = "#F1FA8C",
				green = "#50fa7b",
				purple = "#BD93F9",
				cyan = "#8BE9FD",
				pink = "#FF79C6",
				bright_red = "#FF6E6E",
				bright_green = "#69FF94",
				bright_yellow = "#FFFFA5",
				bright_blue = "#D6ACFF",
				bright_magenta = "#FF92DF",
				bright_cyan = "#A4FFFF",
				bright_white = "#FFFFFF",
				menu = "#21222C",
				visual = "#3E4452",
				gutter_fg = "#4B5263",
				nontext = "#3B4048",
				white = "#ABB2BF",
				black = "#191A21",
			},
			-- show the '~' characters after the end of buffers
			show_end_of_buffer = true, -- default false
			transparent_bg = true, -- default false
			lualine_bg_color = "#44475a", -- default nil
			italic_comment = true, -- default false
			-- overrides the default highlights with table see `:h synIDattr`
			-- You can use overrides as table like this
			-- overrides = {
			--   NonText = { fg = "white" }, -- set NonText fg to white
			--   NvimTreeIndentMarker = { link = "NonText" }, -- link to NonText highlight
			--   Nothing = {} -- clear highlight of Nothing
			-- },
			-- Or you can also use it like a function to get color from theme
			-- overrides = function (colors)
			--   return {
			--     NonText = { fg = colors.white }, -- set NonText fg to white of theme
			--   }
			-- end,
			overrides = {},
		},
		config = function(_, opts)
			require("dracula").setup(opts)
			vim.cmd("colorscheme dracula")
		end,
	},
	{
		-- eldritch theme
		"eldritch-theme/eldritch.nvim",
		lazy = true,
		-- priority = 1000,
		opts = {
			transparent = true,
			terminal_colors = true,
			styles = {
				comments = { italic = true },
				keywords = { bold = true, italic = true },
				functions = { bold = true },
				variables = {},
				sidebars = "transparent",
				floats = "transparent",
			},
			sidebars = {
				--"qf",
				--"help",
				--"terminal",
				--"packer",
			},
			hide_inactive_statusline = false,
			dim_inactive = false,
			lualine_bold = true,
			on_colors = function(colors)
				colors.error = "ff0000"
			end,
			--on_highlights = function (highlights, colors) end,
		},
		config = function(opts)
			require("eldritch").setup(opts)
		end,
	},
	{
		-- github颜色主题
		"projekt0n/github-nvim-theme",
		name = "github-theme",
		opts = {
			transparent = false,
			styles = {
				sidebars = "transparent", -- 侧边栏透明（如NvimTree）
				floats = "transparent", -- 浮动窗口透明（如LSP提示）
				buffers = "transparent",
			},
		},
		lazy = true, -- make sure we load this during startup if it is your main colorscheme
		--priority = 1000, -- make sure to load this before all the other start plugins
		config = function()
			if vim.g.neovide then
				require("github-theme").setup({})
			--vim.cmd('colorscheme github_dark_default')
			else
				require("github-theme").setup({})
			end
		end,
	},
	{
		-- gruvbox主题
		"ellisonleao/gruvbox.nvim",
		--priority = 1000,
		lazy = true,
		opts = {
			terminal_colors = true, -- add neovim terminal colors
			undercurl = true,
			underline = true,
			bold = true,
			italic = {
				strings = true,
				emphasis = true,
				comments = true,
				operators = false,
				folds = true,
			},
			strikethrough = true,
			invert_selection = false,
			invert_signs = false,
			invert_tabline = false,
			inverse = true, -- invert background for search, diffs, statuslines and errors
			contrast = "", -- can be "hard", "soft" or empty string
			palette_overrides = {},
			overrides = {},
			dim_inactive = false,
			transparent_mode = false,
		},
		config = function(opts)
			require("gruvbox").setup(opts)
		end,
	},
	{
		"rebelot/kanagawa.nvim",
		lazy = true,
		opts = {
			compile = false, -- enable compiling the colorscheme
			undercurl = true, -- enable undercurls
			commentStyle = { italic = true },
			functionStyle = {},
			keywordStyle = { italic = true },
			statementStyle = { bold = true },
			typeStyle = {},
			transparent = false, -- do not set background color
			dimInactive = false, -- dim inactive window `:h hl-NormalNC`
			terminalColors = true, -- define vim.g.terminal_color_{0,17}
			colors = { -- add/modify theme and palette colors
				palette = {},
				theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
			},
			-- overrides = function(colors) -- add/modify highlights
			-- 	return {}
			-- end,
			theme = "wave", -- Load "wave" theme
			background = { -- map the value of 'background' option to a theme
				dark = "wave", -- try "dragon" !
				light = "lotus",
			},
		},
		config = function(opts)
			require("kanagawa").setup(opts)
		end,
	},
	{
		-- nightfox颜色主题
		"EdenEast/nightfox.nvim",
		lazy = true,
		opts = {
			options = {
				-- Compiled file's destination location
				compile_path = vim.fn.stdpath("cache") .. "/nightfox",
				compile_file_suffix = "_compiled", -- Compiled file suffix
				transparent = false, -- Disable setting background
				terminal_colors = true, -- Set terminal colors (vim.g.terminal_color_*) used in `:terminal`
				dim_inactive = false, -- Non focused panes set to alternative background
				module_default = true, -- Default enable value for modules
				colorblind = {
					enable = false, -- Enable colorblind support
					simulate_only = false, -- Only show simulated colorblind colors and not diff shifted
					severity = {
						protan = 0, -- Severity [0,1] for protan (red)
						deutan = 0, -- Severity [0,1] for deutan (green)
						tritan = 0, -- Severity [0,1] for tritan (blue)
					},
				},
				styles = { -- Style to be applied to different syntax groups
					comments = "NONE", -- Value is any valid attr-list value `:help attr-list`
					conditionals = "NONE",
					constants = "NONE",
					functions = "NONE",
					keywords = "NONE",
					numbers = "NONE",
					operators = "NONE",
					strings = "NONE",
					types = "NONE",
					variables = "NONE",
				},
				inverse = { -- Inverse highlight for different types
					match_paren = false,
					visual = false,
					search = false,
				},
				-- List of various plugins and additional options
				modules = {},
			},
			palettes = {},
			specs = {},
			groups = {},
		},
		config = function(_, opts)
			require("nightfox").setup(opts)
		end,
	},
	{
		-- night owl 颜色主题
		"oxfist/night-owl.nvim",
		lazy = true, -- make sure we load this during startup if it is your main colorscheme
		priority = 1000, -- make sure to load this before all the other start plugins
		opts = {
			bold = true,
			italics = true,
			underline = true,
			undercurl = true,
			transparent_background = false,
		},
		config = function(opts)
			require("night-owl").setup(opts)
			vim.cmd.colorscheme("night-owl")
		end,
	},
	{
		-- oneark颜色主题
		"olimorris/onedarkpro.nvim",
		--priority = 1000, -- Ensure it loads first
		--event = "ColorScheme",
		lazy = true,
		opts = {
			colors = {}, -- Override default colors or create your own
			highlights = {}, -- Override default highlight groups or create your own
			styles = { -- For example, to apply bold and italic, use "bold,italic"
				types = "bold", -- Style that is applied to types
				methods = "NONE", -- Style that is applied to methods
				numbers = "NONE", -- Style that is applied to numbers
				strings = "NONE", -- Style that is applied to strings
				comments = "italic", -- Style that is applied to comments
				keywords = "bold", -- Style that is applied to keywords
				constants = "bold", -- Style that is applied to constants
				functions = "bold,italic", -- Style that is applied to functions
				operators = "bold", -- Style that is applied to operators
				variables = "NONE", -- Style that is applied to variables
				parameters = "NONE", -- Style that is applied to parameters
				conditionals = "NONE", -- Style that is applied to conditionals
				virtual_text = "NONE", -- Style that is applied to virtual text
			},
			filetypes = { -- Override which filetype highlight groups are loaded
				c = true,
				comment = true,
				go = true,
				html = true,
				java = true,
				javascript = true,
				json = true,
				lua = true,
				markdown = true,
				php = true,
				python = true,
				ruby = false,
				rust = true,
				scss = true,
				toml = true,
				typescript = true,
				typescriptreact = true,
				vue = true,
				xml = true,
				yaml = true,
			},
			plugins = { -- Override which plugin highlight groups are loaded
				aerial = true,
				barbar = true,
				blink_cmp = true,
				codecompanion = true,
				copilot = true,
				dashboard = true,
				flash_nvim = true,
				gitgraph_nvim = true,
				gitsigns = true,
				hop = true,
				indentline = true,
				leap = true,
				lsp_saga = true,
				lsp_semantic_tokens = true,
				marks = true,
				mini_diff = true,
				mini_icons = true,
				mini_indentscope = true,
				mini_test = true,
				neotest = true,
				neo_tree = true,
				nvim_cmp = true,
				nvim_bqf = true,
				nvim_dap = true,
				nvim_dap_ui = true,
				nvim_hlslens = true,
				nvim_lsp = true,
				nvim_navic = true,
				nvim_notify = true,
				nvim_tree = true,
				nvim_ts_rainbow = true,
				op_nvim = true,
				packer = true,
				persisted = true,
				polygot = true,
				rainbow_delimiters = true,
				render_markdown = true,
				startify = true,
				telescope = true,
				toggleterm = true,
				treesitter = true,
				trouble = true,
				vim_ultest = true,
				which_key = true,
				vim_dadbod_ui = true,
			},
			options = {
				cursorline = false, -- Use cursorline highlighting?
				transparency = true, -- Use a transparent background?
				terminal_colors = true, -- Use the theme's colors for Neovim's :terminal?
				lualine_transparency = true, -- Center bar transparency?
				highlight_inactive_windows = false, -- When the window is out of focus, change the normal background?
			},
		},
		config = function(_, opts)
			require("onedarkpro").setup(opts)
			--vim.cmd("colorscheme onedark")
		end,
	},
	{
		-- nord 颜色主题
		"AlexvZyl/nordic.nvim",
		lazy = true,
		priority = 1000,
		opts = {
			-- Enable bold keywords.
			bold_keywords = false,
			-- Enable italic comments.
			italic_comments = true,
			-- Enable editor background transparency.
			transparent = {
				-- Enable transparent background.
				bg = false,
				-- Enable transparent background for floating windows.
				float = false,
			},
			-- Enable brighter float border.
			bright_border = false,
			-- Reduce the overall amount of blue in the theme (diverges from base Nord).
			reduced_blue = true,
			-- Swap the dark background with the normal one.
			swap_backgrounds = false,
			-- Cursorline options.
			cursorline = {
				-- Bold font in cursorline.
				bold = false,
				-- Bold cursorline number.
				bold_number = true,
				-- Available styles: 'dark', 'light'.
				theme = "dark",
				-- Blending the cursorline bg with the buffer bg.
				blend = 0.85,
			},
			-- Visual selection options.
			visual = {
				-- Bold font in visual selection.
				bold = false,
				-- Bold visual selection number.
				bold_number = true,
				-- Available styles: 'dark', 'light'.
				theme = "dark",
				-- Blending the visual selection bg with the buffer bg.
				blend = 0.85,
			},
			noice = {
				-- Available styles: `classic`, `flat`.
				style = "classic",
			},
			telescope = {
				-- Available styles: `classic`, `flat`.
				style = "flat",
			},
			leap = {
				-- Dims the backdrop when using leap.
				dim_backdrop = false,
			},
			ts_context = {
				-- Enables dark background for treesitter-context window
				dark_background = true,
			},
		},
		config = function(opts)
			-- require("nordic").load()
			require("nordic").setup(opts)
		end,
	},
	{
		-- onenord颜色主题
		"rmehri01/onenord.nvim",
		lazy = true,
		--event = "ColorScheme",
		opts = {
			theme = "dark", -- "dark" or "light". Alternatively, remove the option and set vim.o.background instead
			borders = true, -- Split window borders
			fade_nc = false, -- Fade non-current windows, making them more distinguishable
			-- Style that is applied to various groups: see `highlight-args` for options
			styles = {
				comments = "italic",
				strings = "NONE",
				keywords = "bold",
				functions = "bold",
				variables = "NONE",
				diagnostics = "underline",
			},
			disable = {
				background = false, -- Disable setting the background color
				float_background = false, -- Disable setting the background color for floating windows
				cursorline = false, -- Disable the cursorline
				eob_lines = true, -- Hide the end-of-buffer lines
			},
			-- Inverse highlight for different groups
			inverse = {
				match_paren = false,
			},
			custom_highlights = {}, -- Overwrite default highlight groups
			custom_colors = {}, -- Overwrite default colors
		},
		config = function(_, opts)
			require("onenord").setup(opts)
		end,
	},
	{
		-- solarized osaka 颜色主题
		"craftzdog/solarized-osaka.nvim",
		lazy = true,
		priority = 1000,
		opts = {
			-- your configuration comes here
			-- or leave it empty to use the default settings
			transparent = true, -- Enable this to disable setting the background color
			terminal_colors = true, -- Configure the colors used when opening a `:terminal` in [Neovim](https://github.com/neovim/neovim)
			styles = {
				-- Style to be applied to different syntax groups
				-- Value is any valid attr-list value for `:help nvim_set_hl`
				comments = { italic = true },
				keywords = { italic = true, bold = true },
				functions = { bold = true },
				variables = { bold = true },
				-- Background styles. Can be "dark", "transparent" or "normal"
				sidebars = "dark", -- style for sidebars, see below
				floats = "dark", -- style for floating windows
			},
			sidebars = { "qf", "help" }, -- Set a darker background on sidebar-like windows. For example: `["qf", "vista_kind", "terminal", "packer"]`
			day_brightness = 0.3, -- Adjusts the brightness of the colors of the **Day** style. Number between 0 and 1, from dull to vibrant colors
			hide_inactive_statusline = false, -- Enabling this option, will hide inactive statuslines and replace them with a thin border instead. Should work with the standard **StatusLine** and **LuaLine**.
			dim_inactive = false, -- dims inactive windows
			lualine_bold = false, -- When `true`, section headers in the lualine theme will be bold
		},
		config = function(opts)
			require("solarized-osaka").setup(opts)
		end,
	},
}
