-- 浮动消息框
return {
    "folke/noice.nvim",
    event = "VeryLazy",
    enable = not vim.g.neovide,
    dependencies = {
        "MunifTanjim/nui.nvim",
        "rcarriga/nvim-notify",
    },
    opts = {
        popumenu = {
            enabled = false,
        },
        --lsp = {
        --override = {
        --["vim.lsp.util.convert_input_to_markdown_lines"] = true,
        --["vim.lsp.util.stylize_markdown"] = true,
        --["cmp.entry.get_documentation"] = true,
        --},
        --},
        presets = {
            bottom_seaarch = false,
            command_palette = true,
            long_message_to_split = true,
            inc_rename = false,
            lsp_doc_border = true,
        },
        routes = {
            { filter = { event = "msg_show", kind = "search_count" }, opts = { skip = true } },
            { filter = { event = "msg_show", kind = "" },             opts = { skip = true } },
        },
    },
}
