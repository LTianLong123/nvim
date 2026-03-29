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
vim.api.nvim_create_autocmd('TextYankPost', {
    callback = function ()
        vim.highlight.on_yank({
            higroup="IncSearch",
            timeout=300
        })
    end
})
