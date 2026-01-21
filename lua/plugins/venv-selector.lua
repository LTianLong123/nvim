-- 识别python虚拟环境
return {
	"linux-cultist/venv-selector.nvim",
    --[[ event = "BufReadPost", ]]
    filetype = "python",
	dependencies = {
		"neovim/nvim-lspconfig",
		{ "nvim-telescope/telescope.nvim", branch = "0.1.x", dependencies = { "nvim-lua/plenary.nvim" } }, -- optional: you can also use fzf-lua, snacks, mini-pick instead.
	},
	ft = "python", -- Load when opening Python files
	keys = {
		{ "<leader>vf", "<cmd>VenvSelect<cr>", { desc = "[Venv] Find and Select" } }, -- Open picker on keymap
	},
	opts = { -- this can be an empty lua table - just showing below for clarity.
		search = {}, -- if you add your own searches, they go here.
		options = {}, -- if you add plugin options, they go here.
	},
}
