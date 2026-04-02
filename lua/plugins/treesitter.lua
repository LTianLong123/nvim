return {
	{
		-- 代码识别与高亮
		"nvim-treesitter/nvim-treesitter",
		event = "VeryLazy",
		build = ":TSUpdate",
		main = "nvim-treesitter.configs",
		branch = "master",
		opts = {
			ensure_installed = {
				"bash", --bash终端
				"c", --c语言
				"c_sharp", --c#语言
				"cmake", --cmake语言
				"cpp", --c++语言
				"css", --css语言
				"csv", --csv表格数据
				"dart", --dart应用开发
				"gitignore", --git_ignore配置
				"html", --html语言
				"java", --java语言
				"javascript", --js语言
				"json", --json语言
				"latex", --latex语言
				"lua", --lua语言
				"markdown", --markdown语言
				"markdown_inline", -- markdown链接
				"python", --python语言
				"r", --r语言
				"rust", --rust语言
				"scss",
				"sql", --sql语言
				"toml", --toml语言
				"typescript", --ts语言
				"typst", --typst语言
				"vim", --vimscript语言
				"vue", --vue框架
				"yaml", --yaml语言
			},
			highlight = { enable = true },
		},
		opts_extend = { "ensure_installed" },
		-- branch = "main",
		-- config = function()
		--     local nvim_treesitter = require "nvim-treesitter"
		--     nvim_treesitter.setup()
		--
		--     local ensure_installed = { "lua", "toml", "c", "cpp", "css", "html", "java", "javascript", "markdown", "python", "sql" }
		--     local pattern = {}
		--     for _, parser in ipairs(ensure_installed) do
		--         -- neovim 自己的 api，找不到这个 parser 会报错
		--         local has_parser, _ = pcall(vim.treesitter.language.inspect, parser)
		--
		--         if not has_parser then
		--             -- install 是 nvim-treesitter 的新 api，默认情况下无论是否安装 parser 都会执行，所以这里我们做一个判断
		--             nvim_treesitter.install(parser)
		--         else
		--             -- 新版本需要手动启动高亮，但没有安装相应 parser会导致报错
		--             pattern = vim.tbl_extend("keep", pattern, vim.treesitter.language.get_filetypes(parser))
		--         end
		--     end
		--     vim.api.nvim_create_autocmd("FileType", {
		--         pattern = pattern,
		--         callback = function()
		--             vim.treesitter.start()
		--         end,
		--     })
		--     -- VeryLazy 晚于 FileType，所以需要手动触发一下
		--     vim.api.nvim_exec_autocmds("FileType", {})
		-- end,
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
