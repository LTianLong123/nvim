-- nvim/lua/plugins/cmp.lua
-- cmp代码补全
return {
	-- nvim-cmp 主插件
	"hrsh7th/nvim-cmp",
	dependencies = {
		"hrsh7th/cmp-nvim-lsp", -- LSP 补全源
		"hrsh7th/cmp-buffer", -- 缓冲区补全
		"hrsh7th/cmp-path", -- 文件路径补全
		"hrsh7th/cmp-cmdline", -- 命令行补全
		"saadparwaiz1/cmp_luasnip", -- Snippet 补全（需搭配 luasnip）
		"L3MON4D3/LuaSnip", -- Snippet 引擎
		"rafamadriz/friendly-snippets", -- 通用代码片段
		--'nvim-tree/nvim-web-devicons',  -- 图标
		"onsails/lspkind.nvim", -- 图标补全
		"hrsh7th/cmp-vsnip", --vsnip
		"hrsh7th/vim-vsnip",
	},
	--event = "BufReadPost",
	event = "InsertEnter",
	opts = {},
	config = function()
		local cmp_status_ok, cmp = pcall(require, "cmp")
		if not cmp_status_ok then
			return
		end

		local snip_status_ok, luasnip = pcall(require, "luasnip")
		if not snip_status_ok then
			return
		end

		local lspkind_status_ok, lspkind = pcall(require, "lspkind")
		if not lspkind_status_ok then
			return
		end

		require("luasnip.loaders.from_vscode").lazy_load({ paths = "~/.config/nvim/snippets" })
		--require("luasnip.loaders.from_vscode").lazy_load()
		--require("luasnip.loaders.from_snipmate").lazy_load({ paths = "~/.config/nvim/snippets" })
		-- require("luasnip.loaders.from_lua").lazy_load({ paths = "~/.config/nvim/snippets" })

		-- 下面会用到这个函数
		local check_backspace = function()
			local col = vim.fn.col(".") - 1
			return col == 0 or vim.fn.getline("."):sub(col, col):match("%s")
		end

		cmp.setup({
			window = {
				completion = cmp.config.window.bordered(),
				documentation = cmp.config.window.bordered(),
			},
			formatting = {
				format = lspkind.cmp_format({
					mode = "symbol_text", -- 同时显示图标和文本
					maxwidth = 50, -- 最大宽度
					preset = "default", -- 使用默认图标集
					symbol_map = {
						Text = "",
						Method = "󰆧",
						Function = "󰊕",
						Constructor = "",
						-- 其他类型图标映射...
						Field = "󰇽",
						Variable = "", -- 󰂡
						Class = "󰠱",
						Interface = "",
						Module = "󰕳", -- 󰕳 
						Property = "󰜢",
						Unit = "",
						Value = "󰎠",
						Enum = "",
						Keyword = "󰌋",
						Snippet = "",
						Color = "󰏘",
						File = "󰈙",
						Reference = "",
						Folder = "󰉋",
						EnumMember = "",
						Constant = "󰏿",
						Struct = "",
						Event = "",
						Operator = "󰆕",
						TypeParameter = "󰅲",
						-- end
					},
					before = function(_, vim_item)
						return vim_item
					end,
				}),
			},
			snippet = {
				expand = function(args)
					require("luasnip").lsp_expand(args.body)
				end,
			},
			mapping = cmp.mapping.preset.insert({
				["<C-b>"] = cmp.mapping.scroll_docs(-4),
				["<C-f>"] = cmp.mapping.scroll_docs(4),
				["<C-e>"] = cmp.mapping.abort(), -- 取消补全，esc也可以退出
				-- ["<CR>"] = cmp.mapping.confirm({ select = true }),
				["<CR>"] = cmp.mapping(function(fallback)
					if cmp.visible() then
						-- 获取当前选中的条目
						local entry = cmp.get_selected_entry()
						if entry then
							-- 有选中项：确认补全
							cmp.confirm({ select = false })
						else
							-- 没有选中项：关闭补全菜单，然后执行 Enter 的原始功能（换行）
							cmp.close()
							fallback()
						end
					else
						fallback()
					end
				end, { "i", "s" }),

				["<Tab>"] = cmp.mapping(function(fallback)
					if cmp.visible() then
						cmp.select_next_item()
					elseif luasnip.expandable() then
						luasnip.expand()
					elseif luasnip.expand_or_jumpable() then
						luasnip.expand_or_jump()
					elseif check_backspace() then
						fallback()
					else
						fallback()
					end
				end, {
					"i",
					"s",
				}),

				["<S-Tab>"] = cmp.mapping(function(fallback)
					if cmp.visible() then
						cmp.select_prev_item()
					elseif luasnip.jumpable(-1) then
						luasnip.jump(-1)
					else
						fallback()
					end
				end, {
					"i",
					"s",
				}),
			}),

			-- 这里重要
			sources = cmp.config.sources({
				{ name = "nvim_lsp" },
				{ name = "luasnip" },
				{ name = "path" },
			}, {
				{ name = "buffer" },
			}),
		})
		cmp.setup.cmdline({ ":", "/", "?", "!" }, {
			mapping = cmp.mapping.preset.cmdline(), -- 启用默认快捷键
			sources = {
				{ name = "cmdline" }, -- 命令行历史补全
				{ name = "path" }, -- 文件路径补全（适用于 / 搜索）
				-- 可选：添加 buffer 补全（适用于搜索文本）
				{ name = "buffer", option = { keyword_pattern = [=[[^[:blank:]].*]=] } },
			},
		})
		-- 仅为 `:` 命令行添加额外补全（如 LSP 命令）
		cmp.setup.cmdline(":", {
			sources = cmp.config.sources({
				{ name = "path" }, -- 路径补全
				{ name = "cmdline" }, -- 命令行历史
				{ name = "nvim_lsp" }, -- 可选：LSP 补全（如 Git 命令）
			}),
		})
		-- 关联vim-dadbod
		cmp.setup.filetype({ "sql" }, {
			sources = {
				{ name = "vim-dadbod-completion" },
				{ name = "buffer" },
			},
		})
	end,
}
--󰆧 Function  my_function()
