-- nvim/lua/plugins/plug-setup.lua
-- lazy.nvim插件管理
-- 添加插件管理器
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)

-- 配置信息
require("lazy").setup({
	spec = {
		{ import = "plugins" },
	},
	defaults = {
		lazy = false,
		version = false, -- always use the latest git commit
	},
	install = { colorscheme = { "tokyonight", "catppuccin", "habamax" } },
	checker = {
		enabled = false, -- check for plugin updates periodically
		notify = false, -- notify on update
	},
})
