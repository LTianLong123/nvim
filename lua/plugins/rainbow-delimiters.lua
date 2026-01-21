-- 彩虹括号
return {
	"HiPhish/rainbow-delimiters.nvim",
	event = "BufReadPost",
	lazy = false,
	submodules = false, --false
	--main = "rainbow-delimiters.setup",
	opts = {},
	config = function()
		------------------
		-- 2. 核心配置
		------------------
		local rainbow = require("rainbow-delimiters")
		vim.g.rainbow_delimiters = {
			-- 2-1 全局策略：所有文件默认用 global
			strategy = {
				[""] = rainbow.strategy["global"],
				vim = rainbow.strategy["local"], -- vim 文件用局部策略（可删）
			},
			-- 2-2 查询规则：默认 rainbow-delimiters；lua 可用 blocks 查询
			query = {
				[""] = "rainbow-delimiters",
				lua = "rainbow-blocks",
				-- 如果你想给 Python 单独换查询，取消下行注释
				python = 'rainbow-delimiters',
			},
			-- 2-3 优先级（越大越优先）
			priority = {
				[""] = 110,
				lua = 210,
			},
			-- 2-4 高亮组列表（7 层循环）
			highlight = {
				"RainbowDelimiterRed",
				"RainbowDelimiterYellow",
				"RainbowDelimiterBlue",
				"RainbowDelimiterOrange",
				"RainbowDelimiterGreen",
				"RainbowDelimiterViolet",
				"RainbowDelimiterCyan",
			},
		}

		------------------
		-- 3. 颜色定义（随背景自动切换）
		------------------
		local set_hl = vim.cmd
		if vim.o.background == "dark" then
			set_hl([[
        highlight RainbowDelimiterRed     guifg=#f38ba8
        highlight RainbowDelimiterYellow  guifg=#fae3b0
        highlight RainbowDelimiterBlue    guifg=#89b4fa
        highlight RainbowDelimiterOrange  guifg=#f8bd96
        highlight RainbowDelimiterGreen   guifg=#abe9b3
        highlight RainbowDelimiterViolet  guifg=#cba6f7
        highlight RainbowDelimiterCyan    guifg=#89dceb
      ]])
		else
			set_hl([[
        highlight RainbowDelimiterRed     guifg=#de2c2e
        highlight RainbowDelimiterYellow  guifg=#b08800
        highlight RainbowDelimiterBlue    guifg=#015cc5
        highlight RainbowDelimiterOrange  guifg=#d15704
        highlight RainbowDelimiterGreen   guifg=#18654b
        highlight RainbowDelimiterViolet  guifg=#5b32a3
        highlight RainbowDelimiterCyan    guifg=#0798bc
      ]])
		end
	end,
	-- config = function()
	-- 	require("raindow-delimiters.setup").setup({
	-- 		strategy = {
	-- 			[""] = "rainbow-delimiters.strategy.global",
	-- 			vim = "rainbow-delimiters.strategy.local",
	-- 		},
	-- 		query = {
	-- 			[""] = "rainbow-delimiters",
	-- 			lua = "rainbow-blocks",
	-- 		},
	-- 		priority = {
	-- 			[""] = 110,
	-- 			--lua = 210,
	--                python = 210,
	-- 		},
	-- 		-- highlight = {
	-- 		-- 	"RainbowDelimiterBlue",
	-- 		-- 	"RainbowDelimiterViolet",
	-- 		-- 	"RainbowDelimiterRed",
	-- 		-- 	"RainbowDelimiterYellow",
	-- 		-- 	"RainbowDelimiterGreen",
	-- 		-- 	"RainbowDelimiterOrange",
	-- 		-- 	"RainbowDelimiterCyan",
	-- 		-- },
	-- 	})
	-- end,
}
