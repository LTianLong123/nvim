-- 显示文件树
return {
	"nvim-tree/nvim-tree.lua",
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
		diagnostics = {
			enable = true,
			show_on_dirs = true,
			icons = {
				hint = "",
				info = "",
				warning = "",
				error = "",
			},
		},
		filters = {
			dotfiles = true,
			custom = { "^.git$" },
		},
		git = {
			enable = true,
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
		update_focused_file = {
			enable = true,
			update_cwd = true,
		},
		view = {
			side = "left",
			width = 45,
		},
	},
}
