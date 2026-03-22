-- 绑定快捷键提示
return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		present = "helix",
		triggers = {
			{ "<leader>", mode = { "n", "v" } },
			{ "<leader>d", mode = { "n", "v" } },
			{ "<leader>f", mode = { "n", "v" } },
			{ "<leader>g", mode = { "n", "v" } },
			{ "z", mode = { "n", "v" } },
		},
		win = {
			-- no_overlap = true
			title = false,
			width = 0.6,
		},
		spec = {
			--{ "<leader>cc", group = "<CodeCompanion>", icon = "" }, --AI
			{ "<leader>S", group = "<Snacks>" },
			--{ "<leader>t", group = "<Snacks> Toggle" },
		},
		expand = function(node)
			return not node.desc
		end,
	},
	config = function(_, opts)
		require("which-key").setup(opts)
	end,
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer Local Keymaps (which-key)",
		},
	},
}
