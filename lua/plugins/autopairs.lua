-- 自动补全字符
return {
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
			Rule("$$", "$$", { "tex", "latex", "markdown" }):with_pair(function(opts)
				--return opts.prev_char:match("%$") == nil
                return true
			end),

            Rule("*", "*", { "markdown" }):with_pair(function(opts)
                return true
            end),

            Rule("==", "==", { "markdown" }):with_pair(function(opts)
                return true
            end),

            Rule("~~", "~~", { "markdown" }):with_pair(function(opts)
                return true
            end),

            Rule("```", "```", { "markdown" }):with_pair(function(opts)
                return true
            end),


			-- 输入 | 自动配对 ||
			Rule("|", "|", { "rust", "python" }):with_move(function(opts)
				return true
			end),

			-- 输入 < 自动补全 <>
			Rule("<", ">", { "lua", "java", "markdown", "javascript", "html", "css" }):with_move(
				function(opts)
					return true
				end
			),

			-- 1. 输入 / 自动补全 //
			Rule("/*", "*/", { "c", "cpp", "java", "json" }):with_pair(function(opts)
				return true
			end),

			-- 2. 输入 * 自动补全 **
			-- Rule("*", "*", { "c", "cpp", "java" }):with_move(function(opts)
			-- 	return true
			-- end),
			-- 输入 /* 自动补全 /**/
		})
	end,
}
