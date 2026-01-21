-- lsp应用
return {
    "nvimdev/lspsaga.nvim",
    cmd = "Lspsaga",
    opts = {
        finder = {
            keys = {
                toggle_or_open = "<CR>",
            },
        },
    },
    -- keys = {
    --     { "<leader>lr", ":Lspsaga rename<CR>", { desc = "Rename" }},         -- 变量重命名
    --     { "<leader>lc", ":Lspsaga code_action<CR>" },    -- 提供快速修改
    --     { "<leader>ld", ":Lspsaga goto_definition<CR>" }, -- 跳转到定义处
    --     { "<leader>lh", ":Lspsaga hover_doc<CR>" },      -- 显示帮助文档
    --     { "<leader>lR", ":Lspsaga finder<CR>" },         -- 寻找变量的引用
    --     { "<leader>ln", ":Lspsaga diagnostic_jump_next<CR>" }, -- 跳转至下一个警告
    --     { "<leader>lp", ":Lspsaga diagnostic_jump_prev<CR>" }, -- 跳转至上一个警告
    -- },
}
