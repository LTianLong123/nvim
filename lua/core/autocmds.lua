-- 自动化指令
-- Autocmd
-- terminal for python
vim.api.nvim_create_autocmd({ "TermOpen", "WinEnter" }, {
	callback = function()
		if vim.opt.buftype:get() == "terminal" then
			vim.cmd("set nonu")
			vim.cmd("set norelativenumber")
			vim.cmd("startinsert")
		end
	end,
})
-- Highlight when yank
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank({
			higroup = "IncSearch",
			timeout = 300,
		})
	end,
})
-- 禁用注释自动延续
vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function()
		vim.opt.formatoptions:remove("c")
		vim.opt.formatoptions:remove("r")
		vim.opt.formatoptions:remove("o")
	end,
})
