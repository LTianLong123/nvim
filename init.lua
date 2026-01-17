-- ~/.config/nvim/init.lua  （最顶部）
------ 引用文件 ------
--- core文件
require("core.options")
require("core.keymaps")
require("core.keymaps-md")
require("core.folder")
require("core.autocmds")

-- 自定义
require("core.floaterm")

--- config文件
require("config.plug-setup")

-- 加载自定义主题文件
--require('colors.my_theme').setup()

-- 加载lsp文件内容
vim.cmd("runtime! lsp/*.lua")


