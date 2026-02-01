-- lsp启用
local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("clangd", {
	cmd = { "clangd", "--background-index" },
	filetypes = { "c", "cpp", "objc", "objcpp" },
	capabilities = capabilities,
})

vim.lsp.config("vue_ls", {
    capabilities = capabilities,
})

vim.lsp.config("lua-language-server", {
    capabilities = capabilities,
    filetype = "lua"
})

--vim.lsp.enable("clangd_cmp_nvim_lsp")

-- local lspconfig_status, lspconfig = pcall(require, "lspconfig")
--
-- lspconfig["html"].setup({
--     capabilities = capabilities,
-- })

