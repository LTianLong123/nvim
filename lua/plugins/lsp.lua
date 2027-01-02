return {
	{
		-- lsp管理
		-- new settings:nvim0.11+
		-- require("lspconfig") ==> vim.lsp.config()
		"williamboman/mason.nvim",
		dependencies = {
			"neovim/nvim-lspconfig",
			"williamboman/mason-lspconfig.nvim",
		},
		opts = {
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
		cmd = "Mason",
		--lazy = true,
		config = function(_, opts)
			require("mason").setup(opts)
			local registry = require("mason-registry")

			--------------------------------------------------
			-- 1. 安装 + 生成配置表
			--------------------------------------------------
			local server_configs = {} -- 保存给 nvim 0.11+ 用的配置

			local function prepare(pkg_name, cfg)
				local ok, pkg = pcall(registry.get_package, pkg_name)
				if ok and not pkg:is_installed() then
					pkg:install()
				end

				local lsp_name = require("mason-lspconfig").get_mappings().package_to_lspconfig[pkg_name]
				if not lsp_name then
					vim.notify("No LSP mapping for: " .. pkg_name, vim.log.levels.ERROR)
					return
				end

				-- 通用默认能力
				cfg.capabilities = require("cmp_nvim_lsp").default_capabilities()

				-- 禁用格式化（示例）
				cfg.on_attach = function(client)
					client.server_capabilities.documentFormattingProvider = false
					client.server_capabilities.documentRangeFormattingProvider = false
				end

				server_configs[lsp_name] = cfg
			end

			--------------------------------------------------
			-- 2. 声明需要的服务器
			--------------------------------------------------
			local servers = {
				["lua-language-server"] = {
					settings = { Lua = { diagnostics = { globals = { "vim" } } } },
				}, -- lua
				pyright = {}, -- python
				["typescript-language-server"] = {}, -- web:ts/js
				["html-lsp"] = {}, -- web:html
				["css-lsp"] = {}, -- web:css
				["vue-language-server"] = {}, -- web:vue
				["bash-language-server"] = {}, -- sh/bash
				tombi = {}, -- toml
				["json-lsp"] = {}, -- json
				clangd = {}, -- c/c++
				-- ruff = {},  -- python
				-- basedpyright = {},  -- python
				-- qmlls = {},  -- qml
				-- sqlls = {},  -- sql
				-- ["rust-analyzer"] = {},  -- rust
				-- gopls = {},  -- go
				-- texlab = {},  -- latex
				-- tinymist = {}, -- typst
				-- dcm = {},  -- dart
			}

			for pkg_name, cfg in pairs(servers) do
				prepare(pkg_name, cfg)
			end

			--------------------------------------------------
			-- 3. 把配置写入全局变量，供 lsp/*.lua 读取
			--    （避免在 FileType 阶段反复执行）
			--------------------------------------------------
			vim.g.mason_lsp_configs = server_configs

			--------------------------------------------------
			-- 4. 统一启用时机：VimEnter
			--------------------------------------------------
			vim.api.nvim_create_autocmd("VimEnter", {
				group = vim.api.nvim_create_augroup("MasonLSP-Enable", { clear = true }),
				callback = function()
					for name, cfg in pairs(vim.g.mason_lsp_configs or {}) do
						vim.lsp.config(name, cfg)
						vim.lsp.enable(name)
					end
				end,
			})

			--------------------------------------------------
			-- 5. 诊断样式
			--------------------------------------------------
			vim.diagnostic.config({
				virtual_text = true,
				update_in_insert = true,
			})
		end,
	},
	{
		-- cmp代码补全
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

			-- require("luasnip.loaders.from_vscode").lazy_load({ paths = "~/.config/nvim/snippets" })
			require("luasnip.loaders.from_vscode").lazy_load()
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
	},
	{
		-- lsp启动
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
		},
		lazy = false,
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			local function set_python_path(command)
				local path = command.args
				local clients = vim.lsp.get_clients({
					bufnr = vim.api.nvim_get_current_buf(),
					name = "pyright",
				})
				for _, client in ipairs(clients) do
					if client.settings then
						client.settings.python =
							vim.tbl_deep_extend("force", client.settings.python --[[@as table]], { pythonPath = path })
					else
						client.config.settings =
							vim.tbl_deep_extend("force", client.config.settings, { python = { pythonPath = path } })
					end
					client:notify("workspace/didChangeConfiguration", { settings = nil })
				end
			end
			vim.lsp.config("clangd", {
				cmd = { "clangd", "--background-index" },
				filetypes = { "c", "h", "cpp", "objc", "objcpp", "cuda" },
				capabilities = capabilities,
				root_markers = {
					".clangd",
					".clang-tidy",
					".clang-format",
					"compile_commands.json",
					"compile_flags.txt",
					"configure.ac",
					".git",
				},
			})

			vim.lsp.config("lua_ls", {
				capabilities = capabilities,
				filetypes = { "lua" },
				root_markers = {
					{ ".emmyrc.json", ".luarc.json", ".luarc.jsonc" },
					{ ".luacheckrc", ".stylua.toml", "stylua.toml", "selene.toml", "selene.yml" },
					{ ".git" },
				},
				settings = {
					Lua = {
						codeLens = {
							enable = true,
						},
						hint = {
							enable = true,
							semicolon = "Disable",
						},
					},
				},
			})

			-- css-lsp | cssls
			vim.lsp.config("cssls", {
				cmd = { "vscode-css-language-server", "--stdio" },
				filetypes = { "css", "scss", "less" },
				init_options = {
					provideFormatter = true,
				},
				root_markers = { "package.json", ".git" },
				settings = {
					css = {
						validate = true,
					},
					less = {
						validate = true,
					},
					scss = {
						validate = true,
					},
				},
			})

			-- html-lsp | html
			vim.lsp.config("html", {
				cmd = { "vscode-html-language-server", "--stdio" },
				filetypes = { "html" },
				init_options = {
					configurationSection = { "html", "css", "javascript" },
					embeddedLanguages = {
						css = true,
						html = true,
						javascript = true,
					},
					provideFormatter = true,
				},
				root_markers = { "package.json", ".git" },
				settings = {},
			})

			-- bash-language-server | bashls
			vim.lsp.config("bashls", {
				filetypes = { "bash", "zsh", "sh" },
				cmd = { "bash-language-server", "start" },
				root_markers = { ".git" },
				capabilities = capabilities,
			})

			-- typescript-language-server | ts_ls
			vim.lsp.config("ts_ls", {
				filetypes = {
					"javascript",
					"javascriptreact",
					"javascript.jsx",
					"typescript",
					"typescriptreact",
					"typescript.tsx",
				},
				capabilities = capabilities,
				cmd = { "typescript-language-server", "--stdio" },
				init_options = {
					hostInfo = "neovim",
				},
			})

			-- json-lsp | jsonls
			vim.lsp.config("jsonls", {
				filetypes = { "json", "jsonc" },
				init_options = {
					provideFormatter = true,
				},
				root_markers = { ".git" },
			})

			vim.lsp.config("pyright", {
				filetypes = { "python" },
				cmd = { "pyright-langserver", "--stdio" },
				capabilities = capabilities,
				root_markers = {
					"pyrightconfig.json",
					"pyproject.toml",
					"setup.py",
					"setup.cfg",
					"requirements.txt",
					"Pipfile",
					".git",
				},
				settings = {
					python = {
						analysis = {
							autoSearchPaths = true,
							diagnosticMode = "openFilesOnly",
							useLibraryCodeForTypes = true,
						},
					},
				},
				on_attach = function(client, bufnr)
					vim.api.nvim_buf_create_user_command(bufnr, "LspPyrightOrganizeImports", function()
						local params = {
							command = "pyright.organizeimports",
							arguments = { vim.uri_from_bufnr(bufnr) },
						}
						-- Using client.request() directly because "pyright.organizeimports" is private
						-- (not advertised via capabilities), which client:exec_cmd() refuses to call.
						-- https://github.com/neovim/neovim/blob/c333d64663d3b6e0dd9aa440e433d346af4a3d81/runtime/lua/vim/lsp/client.lua#L1024-L1030
						---@diagnostic disable-next-line: param-type-mismatch
						client.request("workspace/executeCommand", params, nil, bufnr)
					end, {
						desc = "Organize Imports",
					})
					vim.api.nvim_buf_create_user_command(bufnr, "LspPyrightSetPythonPath", set_python_path, {
						desc = "Reconfigure pyright with the provided python path",
						nargs = 1,
						complete = "file",
					})
				end,
			})

			vim.lsp.config("ruff", {
				cmd = { "ruff", "server" },
				filetypes = { "python" },
				root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
				init_options = {
					settings = {},
				},
			})
			vim.lsp.config("basedpyright", {
				cmd = { "basedpyright-langserver", "--stdio" },
				filetypes = { "python" },
				root_markers = {
					"pyrightconfig.json",
					"pyproject.toml",
					"setup.py",
					"setup.cfg",
					"requirements.txt",
					"Pipfile",
					".git",
				},
				-- settings = {
				-- 	basedpyright = {
				-- 		analysis = {
				-- 			autoSearchPaths = true,
				-- 			diagnosticMode = "openFilesOnly",
				-- 		},
				-- 	},
				-- },
			})

			vim.lsp.enable("vue_ls", {
				cmd = { "vue-language-server", "--stdio" },
				filetypes = { "vue" },
				root_markers = { "package.json" },
			})

			vim.lsp.enable("qmlls", {
				filetypes = { "qml" },
			})

			vim.lsp.enable("gopls", {
				filetypes = { "go", "gomod", "gowork", "gotmpl" },
				-- cmd = { "gopls" },
				settings = {
					gopls = {
						semanticTokens = false,
					},
				},
			})

			vim.lsp.enable("nim_langserver", {
				filetypes = { "nim" },
				cmd = { "nimlangserver" },
			})

			vim.lsp.enable("hls", {
				filetypes = { "haskell", "lhaskell", "cabal" },
				cmd = { "haskell-language-server-wrapper", "--lsp" },
			})

			vim.lsp.enable("tombi", {
				cmd = { "tombi", "lsp" },
				filetypes = { "toml" },
				root_markers = { "tombi.toml", "pyproject.toml", ".git" },
			})
		end,
	},
	{
		-- lsp应用
		"nvimdev/lspsaga.nvim",
		event = "LspAttach",
		opts = {
			finder = {
				keys = {
					toggle_or_open = "<CR>",
				},
			},
			finder_definition_icon = " ",
			finder_reference_icon = " ",
			finder_action_keys = {
				vsplit = "h",
				split = "v",
				quit = "q",
				scroll_up = "U",
				scroll_down = "D",
			},
			max_preview_ines = 10,
			lightbulb = {
				enable = false,
				sign = false,
				virtual_text = false,
			},
			outline = {
				win_position = "left", --window position
				win_width = 48, --window width
				auto_preview = true, --auto preview when cursor moved in outline window
				detail = true, --show detail
				auto_close = true, --auto close itself when outline window is last window
				close_after_jump = false, --close after jump
				layout = "normal", --float or normal default is normal when is float above options will ignored
				max_height = 0.5, --height of outline float layout
				left_width = 0.3, --width of outline float layout left window
			},
			use_saga_diagnostic_sign = true,
			error_sign = " ",
			warn_sign = " ",
			hint_sign = " ",
			infor_sign = " ",
			diagnostic_header_icon = " ",
			-- code_action_icon = "# ",
			code_action_prompt = {
				enable = false,
				sign = false,
				--sign_priority = 20,
				virtual_text = false,
			},
			-- code_action_keys = {
			-- 	exec = "<CR>",
			-- 	quit = "qq",
			-- },
			rename_action_keys = {
				exec = "<CR>",
				quit = "qq",
			},
			definition_preview_icon = " ",
			border_style = "single",
			rename_prompt_prefix = "> ",
			server_filetype_map = {},
		},
		config = function(opts)
			require("lspsaga").setup(opts)
		end,
		-- keys = {
		--     { "<leader>lr", ":Lspsaga rename<CR>", { desc = "Rename" }},         -- 变量重命名
		--     { "<leader>lc", ":Lspsaga code_action<CR>" },    -- 提供快速修改
		--     { "<leader>ld", ":Lspsaga goto_definition<CR>" }, -- 跳转到定义处
		--     { "<leader>lh", ":Lspsaga hover_doc<CR>" },      -- 显示帮助文档
		--     { "<leader>lR", ":Lspsaga finder<CR>" },         -- 寻找变量的引用
		--     { "<leader>ln", ":Lspsaga diagnostic_jump_next<CR>" }, -- 跳转至下一个警告
		--     { "<leader>lp", ":Lspsaga diagnostic_jump_prev<CR>" }, -- 跳转至上一个警告
		-- },
	},
	{
		-- linting 工具
		"mfussenegger/nvim-lint",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			"williamboman/mason.nvim",
		},
		opts = {},
		config = function()
			-- 配置 mason 和 lint 列表
			require("mason").setup()
			local ensure_installed = {
				"shellcheck",
				-- "clang-tidy",
			}
			-- 自动安装
			local registry = require("mason-registry")
			registry.refresh(function()
				for _, tool in ipairs(ensure_installed) do
					local p = registry.get_package(tool)
					if not p:is_installed() then
						p:install()
					end
				end
			end)
			-- 配置对应的 linter
			require("lint").linters_by_ft = {
				-- c = { "clang-tidy" },
				-- cpp = { "clang-tidy" },
				sh = { "shellcheck" },
				bash = { "shellcheck" },
			}
			-- 设置自动触发时机
			vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
				callback = function()
					require("lint").try_lint()
				end,
			})
		end,
	},
	{
		-- 自动格式化
		"stevearc/conform.nvim",
		event = "BufWritePre",
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "isort", "black" },
				-- python = { "ruff_organize_imports", "ruff_format" },
				javascript = { "prettierd", "prettier", stop_after_first = true },
				typescript = { "prettierd", "prettier", stop_after_first = true },
				javascriptreact = { "prettierd", "prettier", stop_after_first = true },
				typescriptreact = { "prettierd", "prettier", stop_after_first = true },
				-- html = { "prettierd", "prettier", stop_after_first = true },
				-- css = { "prettierd", "prettier", stop_after_first = true },
				json = { "prettierd", "prettier", stop_after_first = true },
				jsonc = { "prettier" }, -- 针对 .jsonc 文件
				markdown = { "prettier" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				sql = { "sql-formatter" },
				sh = { "shfmt" },
				bash = { "shfmt" },
				graphal = { "prettierd" },
				yaml = { "prettierd" },
				tex = { "tex-fmt" },
			},
			format_on_save = {
				timeout_ms = 2000,
				lsp_fallback = true,
			},
			formatters = {
				prettier = {
					-- 为 jsonc 文件指定 parser
					-- prepend_args = function(ctx)
					-- 	if ctx.filename:match("%.jsonc$") then
					-- 		return { "--parser", "jsonc" }
					-- 	end
					-- 	return {}
					-- end,
				},
			},
		},
	},
	{
		-- 格式化代码
		"nvimtools/none-ls.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		-- lazy = true,
		-- event = "VeryLazy",
		ft = {
			-- "markdown",
			"jsonc",
			"html",
			"css",
			"python",
			"lua",
		},
		config = function()
			local registry = require("mason-registry")

			local function install(name)
				local success, package = pcall(registry.get_package, name)
				if success and not package:is_installed() then
					package:install()
				end
			end

			-- lua
			install("stylua")
			-- c/c++
			install("clang-format")
			-- html/css/javascript/markdown
			install("prettier")
			-- python
			install("black")
			-- java
			--install("google-java-format")
			-- sql
			install("sql-formatter")
			--others
			install("beautysh") --bash
			install("shfmt") --shell
			install("tex-fmt") --latex
			install("tombi") --toml
			install("typstyle") --typst

			local null_ls = require("null-ls")
			null_ls.setup({
				sources = {
					-- lua (good)
					null_ls.builtins.formatting.stylua,

					-- C/C++
					null_ls.builtins.formatting.clang_format.with({
						command = "clang-format", -- 直接调用系统路径
						extra_args = { "--style=file" }, -- 使用项目中的 .clang-format 文件
					}),

					-- HTML/CSS/JavaScript/TypeScript/Markdown (good)
					null_ls.builtins.formatting.prettier.with({
						filetypes = {
							"html",
							"css",
							"javascript",
							"typescript",
							"javascriptreact",
							"typescriptreact",
							-- "markdown",
							"json",
							"jsonc",
						},
						extra_args = { "--prose-wrap", "always" }, -- 对 Markdown 自动换行
					}),

					-- Python
					null_ls.builtins.formatting.black.with({
						command = "black",
						extra_args = { "--fast" }, -- 启用快速模式
					}),

					-- Java (good)
					null_ls.builtins.formatting.google_java_format,

					-- SQL (good)
					null_ls.builtins.formatting.sql_formatter.with({
						extra_args = { "--dialect", "mysql8" }, -- 指定 SQL 方言
					}),

					-- shell
					-- null_ls.builtins.formatting.beautysh.with({
					--     args = { "--indent-size", "4" }
					-- }),
					null_ls.builtins.formatting.shfmt.with({
						extra_args = { "--indent-size", "4" },
					}),

					-- tex
					null_ls.builtins.formatting.typstyle.with({}),
				},
			})
		end,
		keys = {
			{
				"<leader>lf",
				vim.lsp.buf.format,
				desc = "Lsp Format",
			},
		},
	},
	{
		-- org mode in neovim
		"nvim-neorg/neorg",
		enabled = false,
		lazy = false,
		version = "*",
		opts = {
			load = {
				["core.defaults"] = {},
				["core.norg.concealer"] = {},
				["core.norg.dirman"] = {
					config = {
						workspaces = {
							notes = "~/notes/neorg",
						},
					},
				},
			},
		},
		-- config = true,
		config = function(opts)
			require("neorg").setup(opts)
		end,
	},
}
