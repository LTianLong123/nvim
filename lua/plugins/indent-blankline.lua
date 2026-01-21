-- 彩虹缩进
return {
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
}
