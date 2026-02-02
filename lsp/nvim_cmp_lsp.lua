-- lsp启用
local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("clangd", {
	cmd = { "clangd", "--background-index" },
	filetypes = { "c", "h", "cpp", "objc", "objcpp" },
	capabilities = capabilities,
})

vim.lsp.config("lua-language-server", {
	capabilities = capabilities,
	filetype = "lua",
})

vim.lsp.config("bash-language-server", {
	filetypes = { "bash", "zsh", "sh" },
	capabilities = capabilities,
})

vim.lsp.config("typescript-language-server", {
	filetypes = { "javascript", "typescript" },
	capabilities = capabilities,
})

-- vim.lsp.config("vue_ls", {
-- 	capabilities = capabilities,
-- })

-- require("mason-lspconfig").setup({
-- 	ensure_installed = { "lua_ls", "pyright", "vue_ls" }, -- 注意这里没有 'volar'
-- 	handlers = {
-- 		vim.lsp.config("vue_ls", {
-- 			capabilities = capabilities,
-- 		}),
-- 	},
-- })

--vim.lsp.enable("clangd_cmp_nvim_lsp")

-- local lspconfig_status, lspconfig = pcall(require, "lspconfig")
--
-- lspconfig["html"].setup({
--     capabilities = capabilities,
-- })
