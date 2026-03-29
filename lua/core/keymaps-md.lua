-- markdown快捷键
vim.api.nvim_create_autocmd("FileType", {
	pattern = "markdown",
	callback = function()
        -- =============================================== 插件 ========================================================
        vim.keymap.set("n","<leader>mP","<Cmd>MarkdownPreviewToggle<CR>",{ desc = "[MDPreview] Open MD File Preview in Webviewer", silent = true })
        -- =============================================================================================================
        -- 标题
		vim.keymap.set("n", "<leader>it1", "i# <++><ESC>", { buffer = true, noremap = true, desc = "Insert Title一级" })
        --vim.keymap.set("i", "<C-i>t1", "# <++>", { buffer = true, noremap = true, desc = "Insert Title一级" })
		vim.keymap.set("n", "<leader>it2", "i## <++><ESC>", { buffer = true, noremap = true, desc = "Insert Title二级" })
		vim.keymap.set("n", "<leader>it3", "i### <++><ESC>", { buffer = true, noremap = true, desc = "Insert Title三级" })
		vim.keymap.set("n", "<leader>it4", "i#### <++><ESC>", { buffer = true, noremap = true, desc = "Insert Title四级" })
		vim.keymap.set("n", "<leader>it5", "i##### <++><ESC>", { buffer = true, noremap = true, desc = "Insert Title五级" })
		vim.keymap.set("n", "<leader>it6", "i###### <++><ESC>", { buffer = true, noremap = true, desc = "Insert Title六级" })

        -- 引用文本
		vim.keymap.set("n", "<leader>isn", "i> [!note] <++><ESC>", { buffer = true, noremap = true, desc = "Insert note模块" })
		vim.keymap.set("n", "<leader>isq", "i> [!quote] <++><ESC>", { buffer = true, noremap = true, desc = "Insert quote模块" })
		vim.keymap.set("n", "<leader>isw", "i> [!warning] <++><ESC>", { buffer = true, noremap = true, desc = "Insert warning模块" })
		vim.keymap.set("n", "<leader>ist", "i> [!tip] <++><ESC>", { buffer = true, noremap = true, desc = "Insert tip模块" })
		vim.keymap.set("n", "<leader>isd", "i> [!todo] <++><ESC>", { buffer = true, noremap = true, desc = "Insert todo模块" })
		vim.keymap.set("n", "<leader>ise", "i> [!error] <++><ESC>", { buffer = true, noremap = true, desc = "Insert error模块" })
		vim.keymap.set("n", "<leader>ism", "i> [!missing] <++><ESC>", { buffer = true, noremap = true, desc = "Insert missing模块" })
		vim.keymap.set("n", "<leader>isx", "i> [!example] <++><ESC>", { buffer = true, noremap = true, desc = "Insert example模块" })
        vim.keymap.set("n", "<leader>isi", "i> [!important] <++><ESC>", { buffer = true, noremap = true, desc = "Insert important模块" })
        vim.keymap.set("n", "<leader>isc", "i> [!caution] <++><ESC>", { buffer = true, noremap = true, desc = "Insert caution模块" })

        -- 链接
        vim.keymap.set("n", "<leader>in", "i[<++>](https://<++>) <ESC>", { buffer = true, noremap = true, desc = "Insert 网页链接" })
        vim.keymap.set("n", "<leader>inp", "i![<++>](<++>) <ESC>", { buffer = true, noremap = true, desc = "Insert 媒体链接" })

        -- 其他内容
        vim.keymap.set("n", "<leader>il", "i---<CR><ESC>", { buffer = true, noremap = true, desc = "Insert Breakline分割线" })
        vim.keymap.set("n", "<leader>itd", "i- [ ] <++><ESC>", { buffer = true, noremap = true, desc = "Insert TODO待办事项" })
        vim.keymap.set("n", "<leader>id", "i<center><++></center><ESC>", { buffer = true, noremap = true, desc = "Insert css代码块" })

        -- latex公式
        vim.keymap.set("n", "<leader>imm", "i$<++>$<ESC>", { buffer = true, noremap = true, desc = "Insert latex代码行" })
        vim.keymap.set("n", "<leader>imM", "i$$<CR><++><CR>$$<ESC>", { buffer = true, noremap = true, desc = "Insert latex代码块" })
        vim.keymap.set("n", "<leader>im1", "i\\frac{<++>}{<++>}<++><ESC>", { buffer = true, noremap = true, desc = "Insert latex分数" })
        vim.keymap.set("n", "<leader>im2", "i\\lim_{<++>}<++><ESC>", { buffer = true, noremap = true, desc = "Insert latex极限" })
        vim.keymap.set("n", "<leader>im3", "i\\int_{<++>}^{<++>}<++><ESC>", { buffer = true, noremap = true, desc = "Insert latex积分" })
        vim.keymap.set("n", "<leader>im4", "i\\sum_{<++>}^{<++>}<++><ESC>", { buffer = true, noremap = true, desc = "Insert latex求和" })
        vim.keymap.set("n", "<leader>im5", "i\\log_{<++>}{<++>}<++><ESC>", { buffer = true, noremap = true, desc = "Insert latex对数" })
        vim.keymap.set("n", "<leader>im6", "i\\sqrt[<++>]{<++>}<++><ESC>", { buffer = true, noremap = true, desc = "Insert latex开方" })
        vim.keymap.set("n", "<leader>im7", "i\\begin{vmatrix}\n<++> & <++> \\\\ \n<++> & <++> \n\\end{vmatrix}<ESC>0x", { buffer = true, noremap = true, desc = "Insert latex二阶行列式" })
        vim.keymap.set("n", "<leader>im8", "i\\begin{pmatrix}\n<++> & <++> \\\\ \n<++> & <++> \n\\end{pmatrix}<ESC>0x", { buffer = true, noremap = true, desc = "Insert latex二阶矩阵" })
        vim.keymap.set("n", "<leader>im9", "i\\left\\{\\begin{matrix}\n<++> \\\\ \n<++> \n\\end{matrix}\\right<ESC>0x", { buffer = true, noremap = true, desc = "Insert latex列式" })

        -- 添加文本
        vim.keymap.set("n", "<leader>ii", "/<++><CR>:nohl<CR>c4l", { buffer = true, noremap = true, desc = "Insert 文本" })
	end,
})
