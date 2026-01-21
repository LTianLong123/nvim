-- tokyonight颜色主题
local spec = {
	"folke/tokyonight.nvim",
	opts = {
		style = "night",
		transparent = true, -- 关键：启用透明背景
        terminal_colors = true,
        lualine_bold = true,
        cache = true,
		styles = {
			sidebars = "transparent", -- 侧边栏透明（如NvimTree）
			floats = "transparent", -- 浮动窗口透明（如LSP提示）
            buffers = "transparent",
            comments = {
                italic = true
            },
            keywords = {
                italic = true,
                bold = true
            },
            functions = {
                italic = true,
                bold = true
            }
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
}

return spec

--return{
--    "folke/tokyonight.nvim",
--    opts = {
--        style = "storm"
--    },
--    config = function (_, opts)
--        require("tokyonight").setup(opts)
--        vim.cmd("colorscheme tokyonight")
--    end
--}
