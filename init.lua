-- ~/.config/nvim/init.lua
------ 主配置文件 ------
--- core文件夹
-- 核心配置
require("core.options")
-- 全局快捷键
require("core.keymaps")
-- markdown专用快捷键
require("core.keymaps-md")
-- 代码折叠
require("core.folder")
-- 自定义启动命令
require("core.autocmds")
-- 浮动终端
require("core.floaterm")

-- colors文件
--require("colors.personal-theme")

--- config文件
-- lazy.nvim插件管理器配置
require("config.plug-setup")
