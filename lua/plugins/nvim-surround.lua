-- 快速包裹字符
return {
	"kylechui/nvim-surround",
	event = "InsertEnter",
	opts = {
		-- Defines plugin keymaps
		keymaps = {
			insert = "<C-g>s",
			insert_line = "<C-g>S",
			normal = "ys",
			normal_cur = "yss",
			normal_line = "yS",
			normal_cur_line = "ySS",
			visual = "S",
			visual_line = "gS",
			delete = "ds",
			change = "cs",
			change_line = "cS",
		},
		-- Defines surround keys and behavior
		surrounds = {},
		-- Defines aliases
		aliases = {
			["a"] = ">",
			["b"] = ")",
			["B"] = "}",
			["r"] = "]",
			["q"] = { '"', "'", "`" },
			["s"] = { "}", "]", ")", ">", '"', "'", "`" },
		},
		-- Defines highlight behavior
		highlight = {},
		-- Defines cursor behavior
		move_cursor = {},
		-- Defines line indentation behavior
		indent_lines = function(start, stop)
			local b = vim.bo
			-- Only re-indent the selection if a formatter is set up already
			if start < stop and (b.equalprg ~= "" or b.indentexpr ~= "" or b.cindent or b.smartindent or b.lisp) then
				vim.cmd(string.format("silent normal! %dG=%dG", start, stop))
			end
		end,
	},
	config = function(_, opts)
		require("nvim-surround").setup(opts)
	end,
}

--    Old text                    Command         New text
--------------------------------------------------------------------------------
--    surr*ound_words             ysiw)           (surround_words)
--    *make strings               ys$"            "make strings"
--    [delete ar*ound me!]        ds]             delete around me!
--    remove <b>HTML t*ags</b>    dst             remove HTML tags
--    'change quot*es'            cs'"            "change quotes"
--    <b>or tag* types</b>        csth1<CR>       <h1>or tag types</h1>
--    delete(functi*on calls)     dsf             function calls
-- ysiw+y  使用html标签包裹
