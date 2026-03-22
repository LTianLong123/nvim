-- lsp管理
-- new settings:nvim0.11+
-- require("lspconfig") ==> vim.lsp.config()
return {
	"williamboman/mason.nvim",
	dependencies = {
		"neovim/nvim-lspconfig",
		"williamboman/mason-lspconfig",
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
			},
			pyright = {},
			sqlls = {},
			jdtls = {},
			["typescript-language-server"] = {},
			["html-lsp"] = {},
			["css-lsp"] = {},
			clangd = {},
			["bash-language-server"] = {},
			taplo = {},
			["json-lsp"] = {},
			texlab = {},
			["rust-analyzer"] = {},
			["vue-language-server"] = {},
			tinymist = {},
            qmlls = {}
			--dcm = {},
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
}
