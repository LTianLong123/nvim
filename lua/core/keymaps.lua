-- A      shift+a
-- <A-a>  alt+a
-- <CR>   enter
-- <Cmd>  命令行/:

--- 全局变量
local kp = vim.keymap

--- 主键
vim.g.mapleader = " "
--- 全局主键
vim.g.maplocalleader = ","

------ 混合模式
--- 撤销
kp.set({ "n", "i" }, "<C-z>", "<Cmd>undo<CR>", { desc = "Undo" }, { silent = true })
kp.set({ "n", "i" }, "<C-z>", "u", { desc = "Undo" }, { silent = true })
kp.set({ "n", "i" }, "<C-Z>", "<Cmd>redo<CR>", { desc = "Redo_1" }, { silent = true })
kp.set({ "n", "i" }, "<C-r>", "<Cmd>redo<CR>", { desc = "Redo_2" }, { silent = true })

--- 保存
kp.set({ "n", "i" }, "<C-s>", "<Cmd>:w<CR>", { desc = "Save Present File" }, { silent = true })

--- 退出nvim
kp.set({ "n", "x" }, "Q", "<Cmd>:qa<CR>", { desc = "Quit_1" }, { silent = true })
kp.set({ "n", "x" }, "qq", "<Cmd>:q<CR>", { desc = "Quit_2" }, { silent = true })
kp.set({ "n", "x" }, "wq", "<Cmd>:wq<CR>", { desc = "Save and Quit" }, { silent = true })
kp.set({ "n", "x" }, "qa", "<Cmd>:q!<CR>", { desc = "Quit Immediately" }, { silent = true })

--- 移动光标
kp.set({ "n", "x" }, "lb", "^",  { desc = "[N/V] Move to the begin word" }, { silent = true }) -- 跳至行首
kp.set({ "n", "x" }, "lg", "g_", { desc = "[N/V] Move to the end word" }, { silent = true }) -- 跳至行首
kp.set({ "n", "x" }, "l0", "0",  { desc = "[N/V] Move to the begin of line" }, { silent = true }) -- 跳至行尾
kp.set({ "n", "x" }, "le", "$",  { desc = "[N/V] Move to the end of line" }, { silent = true }) -- 跳至行尾
kp.set({ "n", "x" }, "gb", "g0",  { desc = "[N/V] Move to the begin of wrap line" }, { silent = true }) -- 跳至行首
kp.set({ "n", "x" }, "ge", "g$", { desc = "[N/V] Move to the end of wrap line" }, { silent = true }) -- 跳至行首
kp.set({ "n", "x" }, "U", "5k", { desc = "[N/V] Move to 5 Lines Above" }, { silent = true }) -- 快速向上移动
kp.set({ "n", "x" }, "D", "5j", { desc = "[N/V] Move to 5 Lines Below" }, { silent = true }) -- 快速向下移动

-- 设置相对行号
kp.set(
	{ "n", "x" },
	"<leader>rl",
	"<Cmd>lua vim.opt.relativenumber=true<CR>",
	{ desc = "[Relativenumber] Open" },
	{ silent = true }
)
kp.set(
	{ "n", "x" },
	"<leader>rn",
	"<Cmd>lua vim.opt.relativenumber=false<CR>",
	{ desc = "[Relativenumber] Close" },
	{ silent = true }
)

-- 设置行状态
kp.set(
	{ "n", "x" },
	"<leader>wo",
	"<Cmd>lua vim.opt.wrap=true<CR>",
	{ desc = "[Wrap] Open Global Wrap" },
	{ silent = true }
)
kp.set(
	{ "n", "x" },
	"<leader>wn",
	"<Cmd>lua vim.opt.wrap=false<CR>",
	{ desc = "[Wrap] Close Global Wrap" },
	{ silent = true }
)

-- 选择开启vim 提示
kp.set({ "n", "x" }, "<leader>po", ":Precognition toggle<CR>", { desc = "[Precognition] Toggle" }, { silent = true })

-- 粘贴类型
kp.set({"n", "x"}, "<leader>pp", "\"0p", { desc = "[Paste] From Local" })
kp.set({"n", "x"}, "<leader>pP", "\"+p", { desc = "[Paste] From Outside" })

------ 输入模式
--- 退出
kp.set("i", "jk", "<Esc>", { desc = "From InsertMode to NormalMode" }, { silent = true })

--- 移动光标
kp.set("i", "<C-h>", "<Left>", { desc = "[I] Move to Left" }, { silent = true })
kp.set("i", "<C-l>", "<Right>", { desc = "Move to Right" }, { silent = true })
kp.set("i", "<C-j>", "<Down>", { desc = "[I] Move to Below" }, { silent = true })
kp.set("i", "<C-k>", "<Up>", { desc = "[I] Move to Up" }, { silent = true })

------ 选择/视觉模式
--- 移动行
kp.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "[V] Move to Below" }, { silent = true })
kp.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "[V] Move to Up" }, { silent = true })

------ 普通模式
--- 新增窗口
kp.set("n", "<leader>sv", "<C-w>v", { desc = "[N] Open Below Window" }, { silent = true })
kp.set("n", "<leader>sh", "<C-w>s", { desc = "[N] Open Up Window" }, { silent = true })
kp.set("n", "<leader>s<Left>", "<C-w><", { desc = "[N] Resize Window to Left" }, { silent = true })
kp.set("n", "<leader>s<Down>", "<C-w>-", { desc = "[N] Resize Window to Below" }, { silent = true })
kp.set("n", "<leader>s<Up>", "<C-w>+", { desc = "[N] Resize Window to Up" }, { silent = true })
kp.set("n", "<leader>s<Right>", "<C-w>>", { desc = "[N] Resize Window to Right" }, { silent = true })

--- 取消高亮
kp.set("n", "<leader>nh", ":nohl<CR>", { desc = "[N] No Highlight" }, { silent = true })

--- 复制行内容
kp.set("n", "<leader>yb", "y^", { desc = "[Yank] Copy from cursor to the begin" }, { silent = true }) -- 复制光标到行开头的内容
kp.set("n", "<leader>ye", "y$", { desc = "[Yank] Copy from cursor to the end" }, { silent = true }) -- 复制光标到行结尾的内容

--- 设置光标所在行的包裹状态
kp.set("n", "<A-z>", "<Cmd>set wrap!<CR>", { desc = "[Wrap] Set the stastic of wrap" }, { silent = true })

--- 全局替换文本
kp.set("n", "<leader>rwg", [[:%s/\<<C-R><C-W>\>//g<Left><Left>]], { desc = "[N] Replace word globally" }, { silent = true })

--- 当前行替换文本
kp.set("n", "<leader>rwl", [[:s/\<<C-R><C-W>\>//g<Left><Left>]], { desc = "[N] Replace word on current line" }, { silent = true })

--- 诊断信息
kp.set("n", "<leader>gn", function ()
    vim.diagnostic.goto_next()
end, { desc = "[N] Diagnostic" })

-- 临时界面
kp.set("n", "<leader>fs", "<Cmd>new | set buftype=nofile bufhidden=wipe noswapfile<CR>", { desc = "[N] New Scratch File" })

----------------- 插件 ------------------------------
--- Lazy
kp.set("n", "<leader>lz", ":Lazy<CR>", { silent = true }, { desc = "Open Lazy" })

--- nvim-tree
kp.set("n", "<leader>e", ":NvimTreeToggle<CR>", { silent = true }, { desc = "Open/Close NvimTree" })

--- bufferline
kp.set("n", "<leader>b]", ":bnext<CR>", { desc = "[Buffers] Move to next Buffer" }) -- 跳转至下一个标签页
kp.set("n", "L", ":bnext<CR>", { silent = true }, { desc = "[Buffers] Move to next Buffer" }) -- 跳转至下一个标签页
kp.set("n", "<leader>b[", ":bprevious<CR>", { desc = "[Buffers] Move to previous Buffer" }) -- 跳转至上一个标签页
kp.set("n", "H", ":bprevious<CR>", { silent = true }, { desc = "[Buffers] Move to previous Buffer" }) -- 跳转至上一个标签页
kp.set("n", "<leader>bp", ":BufferLinePick<CR>", { desc = "[Buffers] Pick Buffers" }) -- 选择标签页
kp.set("n", "<leader>bd", ":bdelete<CR>", { desc = "[Buffers] Delete Buffer" }) -- 删除标签页

--- hop
kp.set("n", "<leader>hp", ":HopWord<CR>", { silent = true }) -- 跳转字词

-- telescope
--kp.set("n", "<leader>ff", ":Telescope find_files<CR>", { silent = true }) -- 查找文件名
kp.set("n", "<leader>fg", ":Telescope live_grep<CR>", { silent = true }) -- 查找内容
kp.set("n", "<leader>fb", ":Telescope buffers<CR>", { silent = true }) -- 查找标签页
--kp.set("n", "<leader>fh", ":Telescope help_tags<CR>", { silent = true }) -- 帮助提示
kp.set("n", "<leader>fc", ":Telescope colorscheme<CR>", { silent = true }) -- 预览主题颜色
kp.set("n", "<leader>fo", ":Telescope oldfiles<CR>", { silent = true }) -- 查找历史文件
kp.set("n", "<leader>fp", ":Telescope git_files<CR>", { silent = true }) -- 查找git提交

-- snacks(for keymaps,see snacks.lua)
kp.set("n", "<leader>sd", ":lua Snacks.dashboard()<CR>", { desc = "[Snacks] Open Dashboard" }, { silent = true })

-- 终端设置
kp.set({ "n", "i" }, "<A-->", "<Cmd>exe winheight(0)/3.'split' | term<CR>", { desc = "[Term] Open Bottom Terminal" })
kp.set(
	{ "n", "i" },
	"<A-\\>",
	"<Cmd>exe winheight(0)/2.'vsplit' | term<CR>",
	{ desc = "[Term] Open Right Side Terminal" }
)
kp.set(
	{ "n", "i" },
	"<F7>",
	"<Cmd>exe winheight(0)/3.'split' | term python %<CR>",
	{ desc = "[Term] Run Python File in Bottom Terminal" }
)
kp.set(
	{ "n", "i" },
	"<F5>",
	"<Cmd>exe winheight(0)/2.'vsplit' | term python %<CR>",
	{ desc = "[Term] Run Python File in Right Side Terminal" }
)

-- showkeys
kp.set({ "n", "i", "v" }, "<leader>ks", ":ShowkeysToggle<CR>", { desc = "Show Keys" }, { silent = true })

-- open mini files
kp.set("n", "<leader>mf", ":lua MiniFiles.open()<CR>", { silent = true }, { desc = "Open MiniFiles" })

-- markdown-preview
kp.set(
	"n",
	"<leader>mp",
	"<Cmd>MarkdownPreviewToggle<CR>",
	{ silent = true },
	{ desc = "Open Markdown Preview in Webviewer" }
)

-- open keymaps.lua
kp.set(
	"n",
	"<leader>km",
	":e ~/.config/nvim/lua/core/keymaps.lua<CR>",
    { desc = "Open keymaps.lua File" },
	{ silent = true }
)

-- open options.lua
kp.set(
	"n",
	"<leader>fo",
	":e ~/.config/nvim/lua/core/options.lua<CR>",
	{ desc = "Open options.lua File" },
	{ silent = true }
)

-- nvim-colorizer
kp.set("n", "<leader>ca", "<Cmd>ColorizerAttachToBuffer<CR>", { silent = true }, { desc = "[Colorizer] Open" })
kp.set("n", "<leader>cd", "<Cmd>ColorizerDetachFromBuffer<CR>", { silent = true }, { desc = "[Colorizer] Stop" })
kp.set("n", "<leader>ct", "<Cmd>ColorizerToggle<CR>", { silent = true }, { desc = "[Colorizer] Toggle" })

-- nvim-dap
--kp.set('n', '<leader>du', dapui.toggle, {desc = 'DAP: Toggle UI'})

-- which-key
kp.set("n", "<leader>kp", "<Cmd>WhichKey<CR>", { desc = "Which-Key" }, { silent = true })

--lspsaga
kp.set("n", "<leader>lr", ":Lspsaga rename<CR>", { desc = "[Lspsaga] Rename" }) -- 变量重命名
kp.set("n", "<leader>lc", ":Lspsaga code_action<CR>", { desc = "[Lspsaga] Code Action" }) -- 提供快速修改
kp.set("n", "<leader>ldg", ":Lspsaga goto_definition<CR>", { desc = "[Lspsaga] Go to Definition" }) -- 跳转到定义处
kp.set("n", "<leader>ldp", ":Lspsaga peek_definition<CR>", { desc = "[Lspsaga] Peek Definition" }) -- new
kp.set("n", "<leader>ldl", ":Lspsaga show_line_diagnostics<CR>", { desc = "[Lspsaga] Show Line Diagnostics" }) -- 跳转到定义处
kp.set("n", "<leader>ldc", ":Lspsaga show_cursor_diagnostics<CR>", { desc = "[Lspsaga] Show Cursor Diagnostics" }) -- 跳转到定义处
kp.set("n", "<leader>lh", ":Lspsaga hover_doc<CR>", { desc = "[Lspsaga] Hover Document" }) -- 显示帮助文档
kp.set("n", "<leader>lR", ":Lspsaga finder<CR>", { desc = "[Lspsaga] Finder" }) -- 寻找变量的引用
kp.set("n", "<leader>ln", ":Lspsaga diagnostic_jump_next<CR>", { desc = "[Lspsaga] Diagnostic Jump Next" }) -- 跳转至下一个警告
kp.set("n", "<leader>lp", ":Lspsaga diagnostic_jump_prev<CR>", { desc = "[Lspsaga] Diagnostic Jump Preview" }) -- 跳转至上一个警告
