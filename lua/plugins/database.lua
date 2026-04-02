return {
	{
		-- sql 数据库核心功能
		"tpope/vim-dadbod",
		dependencies = {
			"kristijanhusak/vim-dadbod-ui",
			"kristijanhusak/vim-dadbod-completion",
		},
		ft = { "sql", "mysql", "plsql", "sqlite" }, -- Especially relevant for .sql files
		cmd = {
			"DBUI",
			"DBUIToggle",
			"DBUIAddConnection",
			"DBRunQuery",
		},
	},
	{
		-- sql数据库查询核心
		"kristijanhusak/vim-dadbod-ui",
		dependencies = {
			{ "tpope/vim-dadbod", lazy = true },
			{ "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql", "sqlite" }, lazy = true },
		},
		--lazy = true,
		cmd = {
			"DBUI",
			"DBUIToggle",
			"DBUIAddConnection",
			"DBUIFindBuffer",
			"DBRefresh",
		},
		init = function()
			-- Your DBUI configuration
			vim.g.db_ui_use_nerd_fonts = 1
		end,
	},
	{
		-- sql查询语言补全
		"kristijanhusak/vim-dadbod-completion",
		ft = { "sql", "mysql", "plsql", "sqlite" },
		cmd = {
			"DBUI",
			"DBUIToggle",
			"DBUIAddConnection",
			"DBUIFindBuffer",
			"DBRefresh",
		},
		init = function()
			-- Your DBUI configuration
			vim.g.db_ui_use_nerd_fonts = 1
		end,
	},
}
