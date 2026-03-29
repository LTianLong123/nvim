return {
	"rmagatti/alternate-toggler",
	event = "BufReadPost",
	opts = {
		alternates = {
			["=="] = "!=",
			["true"] = "false",
			["True"] = "False",
			["TRUE"] = "FALSE",
			["Yes"] = "No",
			["YES"] = "NO",
			["1"] = "0",
			["<"] = ">",
			['"'] = "'",
			['""'] = "''",
			["+"] = "-",
			["==="] = "!==",
		},
	},
	config = function(opts)
		require("alternate-toggler").setup(opts)
		vim.keymap.set(
			"n",
			"<leader><space>", -- <space><space>
			"<cmd>lua require('alternate-toggler').toggleAlternate()<CR>",
			{ desc = "[Alt-Toggler] Shift", silent = true }
		)
	end,
}
