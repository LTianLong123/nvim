-- 彩虹括号
return {
	"HiPhish/rainbow-delimiters.nvim",
	--event = "VeryLazy",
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
			blacklist = { "c", "cpp", "markdown" },
		}
	end,
}
