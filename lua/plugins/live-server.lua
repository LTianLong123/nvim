-- live server
return {
	{
		"barrett-ruth/live-server.nvim",
		build = "pnpm add -g live-server",
		cmd = { "LiveServerStart", "LiveServerStop" },
		config = true,
		opts = {},
	},
	-- function(opts)
	-- 	require("live-server").setup(opts)
	-- end,
}
