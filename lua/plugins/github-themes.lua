-- github颜色主题
return {
    'projekt0n/github-nvim-theme',
    name = 'github-theme',
    opts = {
        --transparent = true,
        --styles = {
			--sidebars = "transparent", -- 侧边栏透明（如NvimTree）
			--floats = "transparent", -- 浮动窗口透明（如LSP提示）
            --buffers = "transparent",
		--},
    },
    lazy = true, -- make sure we load this during startup if it is your main colorscheme
    --priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
        if vim.g.neovide then
            require('github-theme').setup({})
            --vim.cmd('colorscheme github_dark_default')
        else
            require('github-theme').setup({})
        end
    end,
}
