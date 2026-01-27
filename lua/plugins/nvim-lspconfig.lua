-- nvim/lua/plugins/lsp.lua
-- lsp启动
return {
    {
        "neovim/nvim-lspconfig",
        -- config = function()
        --     local lspconfig = require("lspconfig")
        --     -- 启用 clangd
        --     lspconfig.clangd.setup({
        --         capabilities = require("cmp_nvim_lsp").default_capabilities(),
        --     })
        --     -- 其他 LSP 配置...
        -- end,
        --lazy = true,
        event = "VeryLazy"
    },
}
