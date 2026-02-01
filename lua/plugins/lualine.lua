-- 底部状态栏
return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	--event = { "BufReadPost", "BufNewFile" },
    event = "BufReadPost",
	opts = function()
		-- 根据环境动态设置主题
		-- neivide: github_dark_default; duskfox
		--local theme = vim.g.neovide and "duskfox" or "tokyonight" -- tokyonight, duskfox, catppuccin, vaporwave
		return {
			options = {
				theme = "auto", -- tokyonight, github_dark, gk_default, gk_dimmed,
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
			},
			extensions = { "nvim-tree" },
			sections = {
				lualine_a = {
					"mode",
				},
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = { "filename" },
				lualine_x = {
					"filesize", -- 文件大小
					"encoding", -- 编码类型
				},
				lualine_y = {
					"fileformat",
					"filetype", -- 文件类型
					--"%L:%l:%c",
					"progress",
				},
				lualine_z = {
                    -- 自定义时间
					-- function()
					-- 	return os.date(" %H:%M")
					-- end,
                    "%L:%l:%c",
				},
			},
		}
	end,
	config = function(_, opts)
		require("lualine").setup(opts)
	end,
}
