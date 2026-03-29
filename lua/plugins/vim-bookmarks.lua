return {
	{
		"MattesGroeger/vim-bookmarks",
		event = "BufReadPost",
		config = function()
			vim.cmd([[highlight BookmarkSign ctermbg=NONE ctermfg=160]])
			vim.cmd([[highlight BookmarkLine ctermbg=194 ctermfg=NONE]])
			vim.g.bookmark_sign = ""
			vim.g.bookmark_annotation_sign = "󱖮"
			vim.g.bookmark_highlight_lines = 1
			vim.g.bookmark_save_per_working_dir = 0
			vim.g.bookmark_auto_save = 1
			vim.g.bookmark_manage_per_buffer = 1
			vim.g.bookmark_auto_save_file = "/home/ltianlong123/.vim-bookmarks"
			vim.g.bookmark_show_warning = 0
			vim.g.bookmark_show_toggle_warning = 0
			vim.keymap.set(
				"n",
				"<leader>mm",
				"<cmd>BookmarkToggle<cr>",
				{ desc = "[Bookmarks] Add and Remove", silent = true }
			)
			vim.keymap.set(
				"n",
				"<leader>mi",
				"<cmd>BookmarkAnnotate<cr>",
				{ desc = "[Bookmarks] Add comments", silent = true }
			)
			vim.keymap.set("n", "<leader>mn", "<cmd>BookmarkNext<cr>", { desc = "[Bookmarks] Next", silent = true })
			vim.keymap.set("n", "<leader>mp", "<cmd>BookmarkPrev<cr>", { desc = "[Bookmarks] Prev", silent = true })
			vim.keymap.set(
				"n",
				"<leader>mC",
				"<cmd>BookmarkClear<cr>",
				{ desc = "[Bookmarks] Clear Current File", silent = true }
			)
			vim.keymap.set(
				"n",
				"<leader>mx",
				"<cmd>BookmarkClearAll<cr>",
				{ desc = "[Bookmarks] Clear All", silent = true }
			)
		end,
	},
	{
		"tom-anders/telescope-vim-bookmarks.nvim",
		event = "VeryLazy",
		config = function()
			require("telescope").load_extension("vim_bookmarks")
			vim.keymap.set(
				"n",
				"<leader>ma",
				"<cmd>lua require('telescope').extensions.vim_bookmarks.all()<cr>",
				{ desc = "[Telescope] Bookmarks All", silent = true }
			)
			vim.keymap.set(
				"n",
				"<leader>mc",
				"<cmd>lua require('telescope').extensions.vim_bookmarks.current_file()<cr>",
				{ desc = "[Telescope] Bookmarks Current", silent = true }
			)
		end,
	},
}
