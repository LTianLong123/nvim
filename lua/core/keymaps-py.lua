-- python快捷键
vim.api.nvim_create_autocmd("FileType", {
	pattern = "python",
	callback = function()
		--vim.keymap.set("n", "<leader>im", "i<ESC>", { buffer = true, noremap = true, desc = "Insert Title一级" })
        -- vim.keymap.set({"n", "x"}, "<leader>cbt", [[:s/True/False/g<Left><Left>]], { buffer = true, noremap = true, desc = "[N] 替换当前行True" })
        -- vim.keymap.set({"n", "x"}, "<leader>cbf", [[:s/False/True/g<Left><Left>]], { buffer = true, noremap = true, desc = "[N] 替换当前行False" })
    end,
})
