return {
	-- typescript开发工具
	"pmizio/typescript-tools.nvim",
	ft = { "css", "html", "javascript", "typescript", "javascriptreact", "typescriptreact", "yaml" },
	dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
	opts = {},
	config = function(opts)
		require("typescript-tools").setup(opts)
		vim.keymap.set(
			"n",
			"<leader>tya",
			"<cmd>TSToolsOrganizeImports<cr>",
			{ desc = "[TSTools] Organize Imports", silent = true }
		)
		vim.keymap.set(
			"n",
			"<leader>tym",
			"<cmd>TSToolsAddMissingImports<cr>",
			{ desc = "[TSTools] Add Missing Imports", silent = true }
		)
	end,
}
