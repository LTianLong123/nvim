-- git标注
return {
    "lewis6991/gitsigns.nvim",
    event = "BufReadPost",
    opts = {
        signcolumn = true,
        numhl = true,
        attach_to_untracked = true,
        preview_config = {
            border = "rounded",
        },
        signs = {
            add = { text = "+" },
            change = { text = "~" },
            delete = { text = "-" },
            topdelete = { text = "_" },
            changedelete = { text = "~" },
            untracted = { text = "|" },
        },
        signs_staged = {
            add = { text = "|" },
            change = { text = "|" },
            delete = { text = ">" },
            topdelete = { text = ">" },
            changedelete = { text = "|" },
        },
    },
    config = function(_, opts)
        require("gitsigns").setup(opts)
        --require("scrollbar.handlers.gitsigns").setup()
    end,
}
