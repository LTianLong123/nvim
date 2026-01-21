-- 高亮显示搜索文本
return {
    "kevinhwang91/nvim-hlslens",
    event = "BufReadPost",
    opts = {
        nearest_only = true,
    },
    config = function(_, opts)
        --require("scrollbar.handlers.search").setup(opts)
        vim.api.nvim_set_hl(0, "HlSearchLens", { link = "CurSearch" })
        vim.api.nvim_set_hl(0, "HlSearchLensNear", { fg = "#CBA6F7" })
        require("hlslens").setup(opts)
    end,
    keys = {
        {
            "n",
            "nzz<Cmd>lua require('hlslens').start()<CR>",
            mode = "n",
            desc = "[Hlslens] Next match",
            noremap = true,
            silent = true,
        },
        {
            "N",
            "Nzz<Cmd>lua require('hlslens').start()<CR>",
            mode = "n",
            desc = "[Hlslens] Previous match",
            noremap = true,
            silent = true,
        },
        {
            "*",
            "*<Cmd>lua require('hlslens').start()<CR>",
            mode = "n",
            desc = "[Hlslens] Next match",
            noremap = true,
            silent = true,
        },
        {
            "#",
            "#<Cmd>lua require('hlslens').start()<CR>",
            mode = "n",
            desc = "[Hlslens] Previous match",
            noremap = true,
            silent = true,
        },
        {
            "g*",
            "g*<Cmd>lua require('hlslens').start()<CR>",
            mode = "n",
            desc = "[Hlslens] Next match",
            noremap = true,
            silent = true,
        },
        {
            "g#",
            "g#<Cmd>lua require('hlslens').start()<CR>",
            mode = "n",
            desc = "[Hlslens] Previous match",
            noremap = true,
            silent = true,
        },
        {
            "//",
            "<Cmd>noh<CR>",
            mode = "n",
            desc = "[Hlslens] Clear highlight",
            noremap = true,
            silent = true,
        },
    },
}
