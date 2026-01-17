return {
    "nvim-treesitter/nvim-treesitter",
    event = "BufReadPost",
    build = ":TSUpdate",
    main = "nvim-treesitter.configs",
    branch = "master",
    opts = {
        ensure_installed = {
            "bash",  --bash终端
            "c",  --c语言
            "c_sharp",  --c#语言
            "cmake",  --cmake语言
            "cpp",  --c++语言
            "css",  --css语言
            "csv",  --csv表格数据
            "dart",  --dart应用开发
            "gitignore",  --git_ignore配置
            "html",  --html语言
            "java",  --java语言
            "javascript",  --js语言
            "json",  --json语言
            "latex",  --latex语言
            "lua",  --lua语言
            "markdown",  --markdown语言
            "python",  --python语言
            "r",  --r语言
            "rust",  --rust语言
            "sql",  --sql语言
            "toml",  --toml语言
            "typescript",  --ts语言
            "typst", --typst语言
            "vim",  --vimscript语言
            "vue",  --vue框架
            "yaml",  --yaml语言
        },
        highlight = { enable = true },
    },
    -- branch = "main",
    -- config = function()
    --     local nvim_treesitter = require "nvim-treesitter"
    --     nvim_treesitter.setup()
    --
    --     local ensure_installed = { "lua", "toml", "c", "cpp", "css", "html", "java", "javascript", "markdown", "python", "sql" }
    --     local pattern = {}
    --     for _, parser in ipairs(ensure_installed) do
    --         -- neovim 自己的 api，找不到这个 parser 会报错
    --         local has_parser, _ = pcall(vim.treesitter.language.inspect, parser)
    --
    --         if not has_parser then
    --             -- install 是 nvim-treesitter 的新 api，默认情况下无论是否安装 parser 都会执行，所以这里我们做一个判断
    --             nvim_treesitter.install(parser)
    --         else
    --             -- 新版本需要手动启动高亮，但没有安装相应 parser会导致报错
    --             pattern = vim.tbl_extend("keep", pattern, vim.treesitter.language.get_filetypes(parser))
    --         end
    --     end
    --     vim.api.nvim_create_autocmd("FileType", {
    --         pattern = pattern,
    --         callback = function()
    --             vim.treesitter.start()
    --         end,
    --     })
    --     -- VeryLazy 晚于 FileType，所以需要手动触发一下
    --     vim.api.nvim_exec_autocmds("FileType", {})
    -- end,
}
