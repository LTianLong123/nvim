------ 全局设定------
--- 全局变量
local opt = vim.opt

--- 终端真颜色
opt.termguicolors = true

--- 默认背景
opt.background = "dark"

--- backspace设置
opt.backspace = { "start", "eol", "indent" }

-- 文件编码
vim.g.encoding = "UTF-8" -- vim内部使用编码
opt.fileencodings = { "UTF-8", "cp936" } -- 文件默认保存编码
vim.scriptencoding = "UTF-8"

--- 侧边栏
opt.signcolumn = "yes"

--- 限制字符数
opt.colorcolumn = "100"

--- 行数
opt.number = true
opt.relativenumber = true

--- 保存和加载外部修改
opt.autoread = true

--- 缩进
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftround = true
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true
opt.breakindent = true

-- 自动保存
opt.autowrite = true

-- 延迟与交互
opt.updatetime = 100
opt.timeoutlen = 200
opt.ttimeoutlen = 0

-- 备份与持久化undo
opt.backup = false --禁用备份文件
opt.writebackup = false --禁止写入时备份
opt.swapfile = false --禁用交换文件
opt.undofile = true --启用持久化Undo
-- undo记录文件路径
local undodir = vim.fn.expand("~/.nvim-undodir")
if vim.fn.isdirectory(undodir) == 0 then
	vim.fn.mkdir(undodir, "p")
end
opt.undodir = undodir

--- 行包裹
opt.wrap = true -- true

--- 新建窗口
opt.splitright = true
opt.splitbelow = true
opt.splitkeep = "cursor"

--- 搜索高亮
opt.hlsearch = true
opt.incsearch = true

--- 大小写
opt.ignorecase = true
opt.smartcase = true

--- 鼠标
opt.mouse:append("a")

--- 底边操作显示栏
opt.showcmd = false --true
opt.wildmenu = true
opt.wildmode = "longest:full,full"
opt.cmdheight = 0
opt.laststatus = 3
opt.showmode = false -- 不显示模式
opt.showmatch = true -- 高亮显示括号
opt.inccommand = "split"

--- 剪贴板
opt.clipboard:append("unnamedplus") --系统 --> vim
-- opt.clipboard:append("unnamed")  --vim --> 系统

--- 光标及所在行
opt.guicursor = ""
opt.cursorline = true
opt.cursorcolumn = true
opt.ruler = true

--- 其他设置
opt.list = false --不显示不可见字符
opt.hidden = true -- 允许隐藏buffer
opt.errorbells = true -- 不需要报错声音
opt.redrawtime = 10000
opt.maxmempattern = 20000 -- increase max memory
opt.nrformats = "bin,hex,alpha" -- c-a、c-x按顺序更改数字和字母

-- 光标滚动显示行数和列数
opt.scrolloff = 10
opt.sidescrolloff = 12

opt.conceallevel = 2

-- 窗口边框样式
opt.winborder = "rounded"

-- 虚拟选择()
opt.virtualedit = "block"

-- 默认shell
--opt.shell = ""
-- 让 Neovim 全局使用 pwsh
if vim.fn.has("win32") == 1 then
	vim.opt.shell = "pwsh"
	vim.opt.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command"
	vim.opt.shellquote = ""
	vim.opt.shellxquote = ""
	vim.opt.shellpipe = "| Out-File -Encoding UTF8 %s"
	vim.opt.shellredir = "| Out-File -Encoding UTF8 %s"
end

opt.isfname:append("@-@")

opt.title = true

opt.path:append({ "**" })
opt.wildignore:append({ "*/.git/*" })

vim.g.editorconfig = true

opt.modifiable = true -- 允许缓冲区编辑

-- 自定义主题
--

-- 配置诊断符号
-- local signs = {
-- 	Error = "", -- 你可以使用任何你喜欢的字符或 Unicode 符号
-- 	Warn = "",
-- 	Hint = "",
-- 	Info = "",
-- }
--
-- -- 将符号定义注册到 Vim 中
-- for type, icon in pairs(signs) do
-- 	local hl = "DiagnosticSign" .. type
-- 	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
-- end
--
-- -- 全局配置诊断功能
-- vim.diagnostic.config({
-- 	virtual_text = false, -- 关闭虚拟文本提示（可选）
-- 	signs = true, -- 启用符号显示
-- 	update_in_insert = true,
-- 	underline = true,
-- 	severity_sort = true,
-- })

-- 配置诊断功能，直接在 signs.values 中定义符号
-- vim.diagnostic.config({
-- 	virtual_text = false, -- 关闭虚拟文本提示（可选）
-- 	signs = {
-- 		-- 启用符号显示
-- 		active = true,
-- 		-- 直接在此处定义符号，这是新的推荐方式
-- 		values = {
-- 			{ name = "DiagnosticSignError", text = "e" }, -- 'name' 对应内置的高亮组名
-- 			{ name = "DiagnosticSignWarn", text = "w" },
-- 			{ name = "DiagnosticSignHint", text = "H" },
-- 			{ name = "DiagnosticSignInfo", text = "I" },
-- 		},
-- 	},
-- 	update_in_insert = true,
-- 	underline = true,
-- 	severity_sort = true,
-- })

--- 插件
-- nvimtree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- rainbow-delimiters
vim.g.rainbow_delimiters = {
	strategy = { [""] = "global" },
	query = { [""] = "rainbow-delimiters" },
}

--- 主题
