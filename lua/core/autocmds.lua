-- 自动化指令
-- Autocmd
-- terminal for python
vim.api.nvim_create_autocmd({"TermOpen", "WinEnter"}, {
    callback = function()
        if vim.opt.buftype:get() == "terminal" then
            vim.cmd("set nonu")
            vim.cmd("set norelativenumber")
            vim.cmd("startinsert")
        end
    end,
})
-- vim.api.nvim_create_autocmd('BufWinEnter', {
--     group = 'IrreplaceableWindows',
--     pattern = '*',
--     callback = function()
--         local filetypes = { 'OverseerList', 'neo-tree' }
--         local buftypes = { 'nofile', 'terminal' }
--         if vim.tbl_contains(buftypes, vim.bo.buftype) and vim.tbl_contains(filetypes, vim.bo.filetype) then
--             vim.cmd 'set winfixbuf'
--         end
--     end,
-- })
