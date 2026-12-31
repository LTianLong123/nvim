return {
	{
		-- 代码识别与高亮
		"nvim-treesitter/nvim-treesitter",
		event = "VeryLazy",
		build = ":TSUpdate",
		branch = "main",
		config = function()
			require("nvim-treesitter").setup({
				install_dir = vim.fn.stdpath("data") .. "/site",
			})
			require("nvim-treesitter").install({
				"bash", --bash终端
				"c", --c语言
				"c_sharp", --c#语言
				"cmake", --cmake语言
				"cpp", --c++语言
				"css", --css语言
				"csv", --csv表格数据
				"dart", --dart应用开发
				"diff", --git diff
				"gitignore", --git_ignore配置
				"go", --go语言
				"haskell", -- haskell language
				"html", --html语言
				"http", --http协议
				"java", --java语言
				"javascript", --js语言
				"jsdoc", --jsdoc
				"json", --json语言
				"latex", --latex语言
				"lua", --lua语言
				"luadoc", --luadoc
				"luap", --luap
				"make", --make language
				"markdown", --markdown语言
				"markdown_inline", -- markdown链接
				"nim", -- nim language
				"python", --python语言
				"r", --r语言
				"regex", --regex
				"rust", --rust语言
				"scss", --scss
				"sql", --sql语言
				"toml", --toml语言
				"tsx", --tsx模板
				"typescript", --ts语言
				"typst", --typst语言
				"vim", --vimscript语言
				"vimdoc", --vimdoc文本
				"vue", --vue框架
				"xml", --xml file
				"yaml", --yaml语言
			})
		end,
	},
	{
		-- treesitter应用
		"nvim-treesitter/nvim-treesitter-context",
		event = "BufReadPost",
		opts = {
			enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
			multiwindow = false, -- Enable multiwindow support.
			max_lines = 5, -- How many lines the window should span. Values <= 0 mean no limit.
			min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
			line_numbers = true,
			multiline_threshold = 20, -- Maximum number of lines to show for a single context
			trim_scope = "outer", -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
			mode = "cursor", -- Line used to calculate context. Choices: 'cursor', 'topline'
			-- Separator between context and content. Should be a single character string, like '-'.
			-- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
			separator = nil,
			zindex = 20, -- The Z-index of the context window
			on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
		},
		config = function(_, opts)
			require("treesitter-context").setup(opts)
		end,
	},
}
