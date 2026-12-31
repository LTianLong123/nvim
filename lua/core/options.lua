-- ==========================================================================
-- Neovim 基础配置 (options.lua)
-- ==========================================================================

local opt = vim.opt

-- ==========================================================================
-- 一、编码与文件读写
-- ==========================================================================

-- 默认文件编码列表: 格式 {"编码1","编码2"} | 默认 {"utf-8"} | 依次尝试解码文件
opt.fileencodings = { "UTF-8", "cp936" }

-- 本源文件中非 ASCII 字符串的编码: 格式 "UTF-8" | 默认 "utf-8"
vim.scriptencoding = "UTF-8"

-- 文件被外部修改后自动重新读取: 格式 true/false | 默认 true
opt.autoread = true

-- 切换/退出缓冲区时自动写回文件: 格式 true/false | 默认 false
opt.autowrite = true

-- 允许切换未保存缓冲区时隐藏缓冲区: 格式 true/false | 默认 true
opt.hidden = true

-- 允许修改缓冲区内容: 格式 true/false | 默认 true(仅影响当前缓冲区)
opt.modifiable = true

-- ==========================================================================
-- 二、备份、交换文件与持久化 Undo
-- ==========================================================================

-- 是否生成备份文件: 格式 true/false | 默认 false
opt.backup = false

-- 写入文件前创建备份: 格式 true/false | 默认 true(backup=false 时无影响)
opt.writebackup = false

-- 是否生成 .swp 交换文件: 格式 true/false | 默认 true
opt.swapfile = false

-- 持久化撤销历史, 重启后仍可撤销: 格式 true/false | 默认 false
opt.undofile = true

-- 撤销文件保存目录: 格式 "路径" | 默认 stdpath("state")/undo | 不存在时自动创建
local undodir = vim.fn.expand("~/.nvim-undodir")
if vim.fn.isdirectory(undodir) == 0 then
	vim.fn.mkdir(undodir, "p")
end
opt.undodir = undodir

-- ==========================================================================
-- 三、界面与外观
-- ==========================================================================

-- 启用 24 位真彩色: 格式 true/false | 默认 false(终端需支持)
opt.termguicolors = true

-- 配色明暗主题: 格式 "dark"/"light" | 默认 "dark"
opt.background = "dark"

-- 在行号列显示符号列(折叠/诊断等): 格式 "yes"/"no"/"auto"/"number" | 默认 "auto"
opt.signcolumn = "yes"

-- 行尾颜色参考线列宽: 格式 "数字" 或 {数字,数字} | 默认 ""
opt.colorcolumn = "100"

-- 显示绝对行号: 格式 true/false | 默认 false
opt.number = true

-- 显示相对行号, 当前行为绝对行号: 格式 true/false | 默认 false
opt.relativenumber = true

-- 自动折行显示长行: 格式 true/false | 默认 true
opt.wrap = true

-- 高亮当前行: 格式 true/false | 默认 false
opt.cursorline = true

-- 高亮当前列: 格式 true/false | 默认 false
opt.cursorcolumn = false

-- 在右下角显示光标位置(行/列): 格式 true/false | 默认 true
opt.ruler = true

-- 显示不可见字符(空格/制表符等): 格式 true/false | 默认 false
opt.list = false

-- 隐藏标记的折叠层级: 格式 0~3 | 默认 0(0=不隐藏, 3=完全隐藏)
opt.conceallevel = 2

-- 光标形状配置: 格式 "模式:形状,..." | 默认空字符串(使用内置默认样式)
opt.guicursor = ""

-- 光标上下保留的上下文行数: 格式 数字 | 默认 0
opt.scrolloff = 6

-- 光标左右保留的上下文列数: 格式 数字 | 默认 0
opt.sidescrolloff = 8

-- 浮动窗口边框样式: 格式 "none"/"single"/"double"/"rounded"/"solid"/"shadow"
-- 默认 "none"(Neovim 0.11+)
opt.winborder = "rounded"

-- 补全弹出菜单边框样式: 格式 同 winborder 可选值 | 默认 ""(Neovim 0.12+)
opt.pumborder = "rounded"

-- 补全弹窗最大高度: 格式 数字 | 默认 0(自动)
opt.pumheight = 12

-- ==========================================================================
-- 四、命令行、状态栏与补全
-- ==========================================================================

-- 在右下角显示正在输入的命令: 格式 true/false | 默认 true
opt.showcmd = false

-- 命令行补全菜单: 格式 true/false | 默认 true
opt.wildmenu = true

-- 补全模式: 格式 "mode1,mode2" | 默认 "full" | 可选 full/longest/list
opt.wildmode = "longest:full,full"

-- 命令行高度: 格式 数字 | 默认 1(0 为隐藏)
opt.cmdheight = 0

-- 状态栏显示方式: 格式 0~3 | 默认 2(3=全局单一状态栏)
opt.laststatus = 3

-- 在命令行显示当前模式: 格式 true/false | 默认 true
opt.showmode = false

-- 高亮匹配的括号: 格式 true/false | 默认 false
opt.showmatch = true

-- 实时预览替换效果: 格式 "nosplit"/"split"/"icon" | 默认 "nosplit"
opt.inccommand = "split"

-- ==========================================================================
-- 五、缩进与文本编辑
-- ==========================================================================

-- 制表符显示宽度: 格式 数字 | 默认 8
opt.tabstop = 4

-- 插入模式下 Tab 使用的空格数: 格式 数字 | 默认 0(跟随 tabstop)
opt.softtabstop = 4

-- 缩进时按 shiftwidth 取整: 格式 true/false | 默认 false
opt.shiftround = true

-- 自动缩进宽度(空格数): 格式 数字 | 默认 8
opt.shiftwidth = 4

-- 将 Tab 转换为空格: 格式 true/false | 默认 false
opt.expandtab = true

-- 自动继承上一行缩进: 格式 true/false | 默认 true
opt.autoindent = true

-- 按语法智能缩进: 格式 true/false | 默认 false
opt.smartindent = true

-- 折行后保持缩进对齐: 格式 true/false | 默认 false
opt.breakindent = true

-- 允许虚拟编辑区域: 格式 ""/"block"/"all"/"insert"/"onemore" | 默认 ""
opt.virtualedit = "block"

-- Backspace 可删除的位置: 格式 {"start","eol","indent"} | 默认所有选项
opt.backspace = { "start", "eol", "indent" }

-- 将 @ 和 - 加入文件名允许字符: 格式 字符串列表 | 默认含 @,不含 -
opt.isfname:append("@-@")

-- ==========================================================================
-- 六、搜索
-- ==========================================================================

-- 搜索时高亮所有匹配项: 格式 true/false | 默认 true
opt.hlsearch = true

-- 增量搜索, 输入时实时匹配: 格式 true/false | 默认 true
opt.incsearch = true

-- 搜索忽略大小写: 格式 true/false | 默认 false
opt.ignorecase = true

-- 含大写字母时强制区分大小写: 格式 true/false | 默认 false
opt.smartcase = true

-- ==========================================================================
-- 七、窗口与滚动
-- ==========================================================================

-- 上下分屏时新窗口位于右侧: 格式 true/false | 默认 false
opt.splitright = true

-- 左右分屏时新窗口位于下方: 格式 true/false | 默认 false
opt.splitbelow = true

-- 分屏后保持光标位置: 格式 "cursor"/"screen"/"topleft" | 默认 "cursor"
opt.splitkeep = "cursor"

-- 窗口标题显示文件名: 格式 true/false | 默认 false
opt.title = true

-- ==========================================================================
-- 八、交互、剪贴板与性能
-- ==========================================================================

-- 让哪些模式支持鼠标: 格式 字符串 | 默认 "nvi" | "a" 表示所有模式
opt.mouse:append("a")

-- 与系统剪贴板互通: 格式 "unnamedplus"/"unnamed" | 默认 ""(使用内部寄存器)
opt.clipboard:append("unnamedplus")

-- 内部更新间隔(毫秒), 影响 CursorHold 与写交换文件: 格式 数字 | 默认 4000
opt.updatetime = 100

-- 等待组合键/映射的最长时间(毫秒): 格式 数字 | 默认 1000
opt.timeoutlen = 200

-- 终端按键序列超时(毫秒), 0 表示立即生效: 格式 数字 | 默认 50
opt.ttimeoutlen = 0

-- 出错时是否响铃: 格式 true/false | 默认 true(设为 false 不响铃)
opt.errorbells = false

-- 语法高亮重绘最长时间(毫秒): 格式 数字 | 默认 2000
opt.redrawtime = 10000

-- 语法匹配模式最大内存(KB): 格式 数字 | 默认 1000
opt.maxmempattern = 20000

-- Ctrl-A/Ctrl-X 递增的数值格式: 格式 字符串列表 | 默认 "bin,octal,hex"
opt.nrformats = "bin,hex,alpha"

-- ==========================================================================
-- 九、文件查找与外部集成
-- ==========================================================================

-- 命令补全递归搜索任意子目录: 格式 字符串 | 默认 ".,/usr/include,,," | "**" 表示递归
opt.path:append({ "**" })

-- 补全时忽略的路径模式: 格式 字符串列表 | 默认 ""
opt.wildignore:append({ "*/.git/*" })

-- 启用 editorconfig 支持: 格式 true/false | 默认 false
vim.g.editorconfig = true

-- ==========================================================================
-- 十、Shell 配置
-- ==========================================================================

-- Windows 平台使用 PowerShell 作为默认 shell: 格式 可执行文件名 | 默认 "cmd.exe"
-- shellcmdflag/shellquote 等仅需在 Windows 下调整, Linux/macOS 保持默认
if vim.fn.has("win32") == 1 then
	vim.opt.shell = "pwsh"
	vim.opt.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command"
	vim.opt.shellquote = ""
	vim.opt.shellxquote = ""
	vim.opt.shellpipe = "| Out-File -Encoding UTF8 %s"
	vim.opt.shellredir = "| Out-File -Encoding UTF8 %s"
end

-- ==========================================================================
-- 十一、插件相关
-- ==========================================================================

-- 禁用内置 netrw 插件(由 nvim-tree 等文件树插件替代): 格式 1 表示禁用 | 默认未设置
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
