-- lsp应用
return {
	"nvimdev/lspsaga.nvim",
	--event = "VeryLazy",
	event = "LspAttach",
	opts = {
		finder = {
			keys = {
				toggle_or_open = "<CR>",
			},
		},
		finder_definition_icon = " ",
		finder_reference_icon = " ",
		finder_action_keys = {
			vsplit = "h",
			split = "v",
			quit = "q",
			scroll_up = "U",
			scroll_down = "D",
		},
		max_preview_ines = 10,
		lightbulb = {
			enable = false,
			sign = false,
			virtual_text = false,
		},
		outline = {
			win_position = "left", --window position
			win_width = 48, --window width
			auto_preview = true, --auto preview when cursor moved in outline window
			detail = true, --show detail
			auto_close = true, --auto close itself when outline window is last window
			close_after_jump = false, --close after jump
			layout = "normal", --float or normal default is normal when is float above options will ignored
			max_height = 0.5, --height of outline float layout
			left_width = 0.3, --width of outline float layout left window
		},
		use_saga_diagnostic_sign = true,
		error_sign = " ",
		warn_sign = " ",
		hint_sign = " ",
		infor_sign = " ",
		diagnostic_header_icon = " ",
		code_action_icon = "# ",
		code_action_prompt = {
			enable = false,
			sign = false,
			--sign_priority = 20,
			virtual_text = false,
		},
		code_action_keys = {
			exec = "<CR>",
			quit = "qq",
		},
		rename_action_keys = {
			exec = "<CR>",
			quit = "qq",
		},
		definition_preview_icon = " ",
		border_style = "single",
		rename_prompt_prefix = "> ",
		server_filetype_map = {},
	},
	config = function(opts)
		require("lspsaga").setup(opts)
	end,
	-- keys = {
	--     { "<leader>lr", ":Lspsaga rename<CR>", { desc = "Rename" }},         -- 变量重命名
	--     { "<leader>lc", ":Lspsaga code_action<CR>" },    -- 提供快速修改
	--     { "<leader>ld", ":Lspsaga goto_definition<CR>" }, -- 跳转到定义处
	--     { "<leader>lh", ":Lspsaga hover_doc<CR>" },      -- 显示帮助文档
	--     { "<leader>lR", ":Lspsaga finder<CR>" },         -- 寻找变量的引用
	--     { "<leader>ln", ":Lspsaga diagnostic_jump_next<CR>" }, -- 跳转至下一个警告
	--     { "<leader>lp", ":Lspsaga diagnostic_jump_prev<CR>" }, -- 跳转至上一个警告
	-- },
}
