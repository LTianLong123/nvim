-- AI相关插件
return {
	{
		"Kurama622/llm.nvim",
		dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim" },
		cmd = { "LLMSessionToggle", "LLMSelectedTextHandler", "LLMAppHandler" },
		config = function()
			require("llm").setup({
				prompt = "请用中文回答",
				max_tokens = 512,
				prefix = {
					user = { text = " : ", hl = "Title" },
					assistant = { text = "󰚩 : ", hl = "Added" },
				},
				url = "http://localhost:11434/api/chat",
				model = "qwen2.5-coder:3b",    -- qwen2.5-coder:1.5b; qwen2.5-coder:3b
				api_type = "ollama",
				-- lsp = {
				-- 	python = { methods = { "definition" } },
				-- 	root_dir = { { "pyproject.toml", "setup.py" }, ".git" },
				-- },
				keys = {
					["Input:Submit"] = { mode = "n", key = "<cr>" },
					["Input:Cancel"] = { mode = { "n", "i" }, key = "<C-c>" },
					["Input:Resend"] = { mode = { "n", "i" }, key = "<C-r>" },
				},
			})
		end,
		keys = {
			{ "<leader>ac", mode = "n", "<cmd>LLMSessionToggle<cr>", desc = "[LLM] Session Toggle" },
			{
				"<leader>ae",
				mode = "v",
				"<cmd>LLMSelectedTextHandler 解释下面这段代码<CR>",
				desc = "[LLM] Explain Visual Codes",
			},
            {
                "<leader>af",
                mode = "v",
                "<cmd>LLMSelectedTextHandler 分析这段代码中可能的错误并提出解决方案<cr>",
                desc = "[LLM] Fix Bugs in Visual Codes"
            },
			{
				"<leader>at",
				mode = "v",
				"<cmd>LLMSelectedTextHandler 英译汉<CR>",
				desc = "[LLM] Trans Visual Words",
			},
		},
	},
}
