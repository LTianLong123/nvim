-- 显示文件树
return {
	"nvim-tree/nvim-tree.lua",
	--event = "VeryLazy",
	cmd = "NvimTreeToggle",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		actions = {
			open_file = {
				quit_on_open = true,
				window_picker = {
					enable = true,
				},
			},
		},
		filters = {
			dotfiles = true,
		},
		renderer = {
			group_empty = true,
			icons = {
				glyphs = {
					folder = {
						arrow_closed = "",
						arrow_open = "",
					},
				},
			},
		},
		sort = {
			sorter = "case_sensitive",
		},
		view = {
			side = "left",
			width = 45,
		},
	},
}
