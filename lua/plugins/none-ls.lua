-- 格式化代码
return {
    "nvimtools/none-ls.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
    },
    event = "BufReadPost",
    --event = "InsertEnter",
    config = function()
        -- 在 config 函数内添加：
        --vim.env.PATH = "D:\\SOFTWARE\\Python3.13.3\\Scripts;" .. vim.env.PATH  -- 替换为你的 Python 路径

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
        install("google-java-format")
        -- sql
        install("sql-formatter")
        --others
        install("beautysh")  --bash
        install("tex-fmt")  --latex
        install("taplo")  --toml
        --[[ install("rustfmt")  --rust ]]
        install("typstyle")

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
                        "markdown",
                        "json",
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
                --null_ls.builtins.formatting.beautysh,

                -- tex
                null_ls.builtins.formatting.typstyle.with({})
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
}
