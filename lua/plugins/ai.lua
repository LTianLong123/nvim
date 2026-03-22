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
				model = "qwen2.5-coder:1.5b", -- qwen2.5-coder:1.5b; qwen2.5-coder:3b
				api_type = "ollama",
				keys = {
					["Input:Submit"] = { mode = "n", key = "<cr>" },
					["Input:Cancel"] = { mode = { "n", "i" }, key = "<C-c>" },
					["Input:Resend"] = { mode = { "n", "i" }, key = "<C-r>" },
				},
			})
		end,
		keys = {
			{ "<leader>alc", mode = "n", "<cmd>LLMSessionToggle<cr>", desc = "[LLM] Session Toggle" },
			{
				"<leader>ale",
				mode = "v",
				"<cmd>LLMSelectedTextHandler 解释下面这段代码<CR>",
				desc = "[LLM] Explain Visual Codes",
			},
			{
				"<leader>alf",
				mode = "v",
				"<cmd>LLMSelectedTextHandler 分析这段代码中可能的错误并提出解决方案<cr>",
				desc = "[LLM] Fix Bugs in Visual Codes",
			},
			{
				"<leader>alt",
				mode = "v",
				"<cmd>LLMSelectedTextHandler 英译汉<CR>",
				desc = "[LLM] Trans Visual Words",
			},
		},
	},
	{
		"yetone/avante.nvim",
		event = "VeryLazy",
		-- lazy = false,
		version = false, -- 设置为 false 以获取最新功能
		build = "make", -- 编译 Rust 组件
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"stevearc/dressing.nvim",
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
			-- 可选：图片粘贴支持
			-- {
			-- 	"HakonHarnes/img-clip.nvim",
			-- 	event = "VeryLazy",
			-- 	opts = {
			-- 		default = {
			-- 			embed_image_as_base64 = false,
			-- 			prompt_for_file_name = false,
			-- 			drag_and_drop = { insert_mode = true },
			-- 		},
			-- 	},
			-- },
			-- 可选：Markdown 渲染
			{
				"MeanderingProgrammer/render-markdown.nvim",
				opts = { file_types = { "markdown", "Avante" } },
				ft = { "markdown", "Avante" },
			},
		},
		opts = {
			-- provider = "ollama",
			-- providers = {
			-- 	ollama = {
			-- 		__inherited_from = "openai", -- 继承 OpenAI 配置格式
			-- 		api_key_name = "", -- Ollama 不需要 API key
			-- 		endpoint = "http://127.0.0.1:11434/v1", -- 注意 /v1 后缀
			-- 		model = "qwen2.5-coder:3b", -- qwen2.5-coder:3b ; qwen2.5-coder:1.5b
			-- 		disable_tools = false, -- Qwen3 支持工具调用，设为 true 如果出错
			-- 		timeout = 60000, -- 本地模型可能需要更长时间
			-- 		extra_request_body = {
			-- 			temperature = 0.7,
			-- 			max_tokens = 4096,
			-- 		},
			-- 	},
			-- },
			-- deepseek api
			--provider = "deepseek",
			-- providers = {
			-- 	deepseek = {
			-- 		__inherited_from = "openai",
			-- 		api_key_name = "DEEPSEEK_API_KEY",
			-- 		endpoint = "https://api.deepseek.com",
			-- 		model = "deepseek-coder",
			-- 		max_tokens = 8192,
			-- 	},
			-- },
			-- 定义所有可用模型
			providers = {
				["deepseek/deekseek-coder"] = {
					__inherited_from = "openai",
                    api_key_name = "DEEPSEEK_API_KEY",
                    -- sk-3182
                    -- ad8e7efe4a97
                    -- 9d86cd3a82f
                    -- 4ce7f
                    endpoint = "https://api.deepseek.com",
					model = "deepseek-coder",
					display_name = "deepseek/deepseek-coder",
				},
				["ollama/qwen2.5-coder:1.5b"] = {
					__inherited_from = "openai",
					api_key_name = "", -- Ollama 不需要 API key
					endpoint = "http://127.0.0.1:11434/v1", -- 注意 /v1 后缀
					model = "qwen2.5-coder:1.5b", -- qwen2.5-coder:3b ; qwen2.5-coder:1.5b
					display_name = "ollama/qwen2.5-coder:1.5b",
					disable_tools = false, -- Qwen3 支持工具调用，设为 true 如果出错
					timeout = 60000, -- 本地模型可能需要更长时间
					extra_request_body = {
						temperature = 0.7,
						max_tokens = 4096,
					},
				},
				["ollama/qwen2.5-coder:3b"] = {
					__inherited_from = "openai",
					api_key_name = "", -- Ollama 不需要 API key
					endpoint = "http://127.0.0.1:11434/v1", -- 注意 /v1 后缀
					model = "qwen2.5-coder:3b", -- qwen2.5-coder:3b ; qwen2.5-coder:1.5b
					display_name = "ollama/qwen2.5-coder:3b",
					disable_tools = false, -- Qwen3 支持工具调用，设为 true 如果出错
					timeout = 60000, -- 本地模型可能需要更长时间
					extra_request_body = {
						temperature = 0.7,
						max_tokens = 4096,
					},
				},
			},
			-- 行为配置
			behaviour = {
				auto_suggestions = false, -- 自动建议（高频率请求，按需开启）
				auto_set_keymaps = true,
				auto_apply_diff_after_generation = false,
				enable_token_counting = true,
			},

			-- 窗口配置
			windows = {
				position = "right",
				width = 32,
				sidebar_header = {
					enabled = true,
					align = "center",
					rounded = true,
				},
				spinner = {
					editing = {
						"⡀",
						"⠄",
						"⠂",
						"⠁",
						"⠈",
						"⠐",
						"⠠",
						"⢀",
						"⣀",
						"⢄",
						"⢂",
						"⢁",
						"⢈",
						"⢐",
						"⢠",
						"⣠",
						"⢤",
						"⢢",
						"⢡",
						"⢨",
						"⢰",
						"⣰",
						"⢴",
						"⢲",
						"⢱",
						"⢸",
						"⣸",
						"⢼",
						"⢺",
						"⢹",
						"⣹",
						"⢽",
						"⢻",
						"⣻",
						"⢿",
						"⣿",
					},
					generating = { "·", "✢", "✳", "∗", "✻", "✽" }, -- '生成中' 状态的旋转字符
					thinking = { "󰟶 ", "󰟷 " }, -- '思考中' 状态的旋转字符
				},
				input = {
					prefix = "> ",
					height = 16, -- 垂直布局中输入窗口的高度
				},
				edit = {
					border = "rounded",
					start_insert = true, -- 打开编辑窗口时开始插入模式
				},
				ask = {
					floating = false, -- 在浮动窗口中打开 'AvanteAsk' 提示
					start_insert = true, -- 打开询问窗口时开始插入模式
					border = "rounded",
					---@type "ours" | "theirs"
					focus_on_apply = "ours", -- 应用后聚焦的差异
				},
			},
			highlights = {
				diff = {
					current = "DiffText",
					incoming = "DiffAdd",
				},
			},
			diff = {
				autojump = true,
				list_opener = "copen",
				--- 覆盖悬停在差异上时的 'timeoutlen' 设置（请参阅 :help timeoutlen）。
				--- 有助于避免进入以 `c` 开头的差异映射的操作员挂起模式。
				--- 通过设置为 -1 禁用。
				override_timeoutlen = 500,
			},
			-- 快捷键映射
			mappings = {
				ask = "<leader>aao", -- 打开侧边栏
				edit = "<leader>aae", -- 编辑选中代码
				refresh = "<leader>aar", -- 刷新
				focus = "<leader>aaf", -- 聚焦侧边栏
				stop = "<leader>aaS", -- 停止生成
				toggle = {
					default = "<leader>aat",
					debug = "<leader>aad",
					hint = "<leader>aah",
					suggestion = "<leader>aas",
					repomap = "<leader>aaR",
				},
				diff = {
					ours = "co",
					theirs = "ct",
					all_theirs = "ca",
					both = "cb",
					cursor = "cc",
					next = "]x",
					prev = "[x",
				},
				cancel = {
					normal = { "<C-c>", "<Esc>", "q" },
					insert = { "<C-c>" },
				},
				sidebar = {
					apply_all = "A",
					apply_cursor = "a",
					retry_user_request = "r",
					edit_user_request = "e",
					switch_windows = "<Tab>",
					reverse_switch_windows = "<S-Tab>",
					remove_file = "d",
					add_file = "@",
					close = { "<Esc>", "q" },
					close_from_input = nil, -- 例如，{ normal = "<Esc>", insert = "<C-d>" }
				},
			},

			-- 建议配置（自动补全）
			suggestion = {
				debounce = 600,
				throttle = 600,
				height = 0.35,
				enabled = false, -- 默认关闭，可按 <leader>as 切换
			},
		},
	},
}
