-- 显示色彩字符串
return {
    "norcalli/nvim-colorizer.lua",
    event = "BufReadPost",
    config = function(_, _)
        require("colorizer").setup({
            -- user_default_options = {
            --     RRGGBBAA = true,
            --     hls_fn = true,
            --     rgb_fn = true,
            -- },
        })
    end,
}
