-- 全局快捷键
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
kp.set({ "n", "i" }, "<C-z>", "<Cmd>undo<CR>", { desc = "Undo", silent = true })
kp.set({ "n", "i" }, "<C-z>", "u", { desc = "Undo", silent = true })
kp.set({ "n", "i" }, "<C-Z>", "<Cmd>redo<CR>", { desc = "Redo_1", silent = true })
kp.set({ "n", "i" }, "<C-r>", "<Cmd>redo<CR>", { desc = "Redo_2", silent = true })

--- 保存
kp.set({ "n", "i" }, "<C-s>", "<Cmd>w<CR>", { desc = "Save Present File", silent = true })

--- 退出nvim
kp.set({ "n", "x" }, "Q", "<Cmd>qa<CR>", { desc = "Quit_1", silent = true })
kp.set({ "n", "x" }, "qq", "<Cmd>q<CR>", { desc = "Quit_2", silent = true })
kp.set({ "n", "x" }, "wq", "<Cmd>wq<CR>", { desc = "Save and Quit", silent = true })
kp.set({ "n", "x" }, "qa", "<Cmd>q!<CR>", { desc = "Quit Immediately", silent = true })

--- 移动光标
kp.set({ "n", "x" }, "[b", "^", { desc = "[N/V] Move to the begin word", silent = true }) -- 跳至行首
kp.set({ "n", "x" }, "[g", "g_", { desc = "[N/V] Move to the end word", silent = true }) -- 跳至行首
kp.set({ "n", "x" }, "[0", "0", { desc = "[N/V] Move to the begin of line", silent = true }) -- 跳至行尾
kp.set({ "n", "x" }, "[e", "$", { desc = "[N/V] Move to the end of line", silent = true }) -- 跳至行尾
kp.set({ "n", "x" }, "gb", "g0", { desc = "[N/V] Move to the begin of wrap line", silent = true }) -- 跳至行首
kp.set({ "n", "x" }, "ge", "g$", { desc = "[N/V] Move to the end of wrap line", silent = true }) -- 跳至行首
kp.set({ "n", "x" }, "U", "10kzz", { desc = "[N/V] Move to 10 Lines Above", silent = true }) -- 快速向上移动
kp.set({ "n", "x" }, "D", "10jzz", { desc = "[N/V] Move to 10 Lines Below", silent = true }) -- 快速向下移动

kp.set({ "n", "x" }, "<leader>vv", "<C-v>", { desc = "[N/V] Block Visual Mode", silent = true }) -- 块状选择

-- 设置相对行号
kp.set(
	{ "n", "x" },
	"<leader>rl",
	"<Cmd>lua vim.opt.relativenumber=true<CR>",
	{ desc = "[Relativenumber] Open", silent = true }
)
kp.set(
	{ "n", "x" },
	"<leader>rn",
	"<Cmd>lua vim.opt.relativenumber=false<CR>",
	{ desc = "[Relativenumber] Close", silent = true }
)

-- 设置行状态
kp.set(
	{ "n", "x" },
	"<leader>wo",
	"<Cmd>lua vim.opt.wrap=true<CR>",
	{ desc = "[Wrap] Open Global Wrap", silent = true }
)
kp.set(
	{ "n", "x" },
	"<leader>wn",
	"<Cmd>lua vim.opt.wrap=false<CR>",
	{ desc = "[Wrap] Close Global Wrap", silent = true }
)

-- 选择开启vim 提示
kp.set({ "n", "x" }, "<leader>po", "<Cmd>Precognition toggle<CR>", { desc = "[Precognition] Toggle", silent = true })

-- 粘贴类型
kp.set({ "n", "x" }, "<leader>pp", '"0p', { desc = "[Paste] From Local", silent = true })
kp.set({ "n", "x" }, "<leader>pP", '"+p', { desc = "[Paste] From Outside", silent = true })

------ 输入模式
--- 退出
kp.set("i", "jk", "<Esc>", { desc = "From InsertMode to NormalMode", silent = true })

--- 移动光标
kp.set("i", "<C-h>", "<Left>", { desc = "[I] Move to Left", silent = true })
kp.set("i", "<C-l>", "<Right>", { desc = "[I] Move to Right", silent = true })
kp.set("i", "<C-j>", "<Down>", { desc = "[I] Move to Below", silent = true })
kp.set("i", "<C-k>", "<Up>", { desc = "[I] Move to Up", silent = true })

------ 选择/视觉模式
--- 移动行
kp.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "[V] Move to Below", silent = true })
kp.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "[V] Move to Up", silent = true })

-- 选择区域替换文本
kp.set(
	"v",
	"<leader>rwv",
	[[:s/\<<C-R><C-W>\>//g<Left><Left>]],
	{ desc = "[V] Replace word on select area", silent = true }
)

------ 普通模式
--- 跨行移动
kp.set(
	"n",
	"j",
	[[v:count?'j':'gj']],
	{ desc = "[N] 自由下移一行，无视wrap", silent = true, noremap = true, expr = true }
)
kp.set(
	"n",
	"k",
	[[v:count?'k':'gk']],
	{ desc = "[N] 自由上移一行，无视wrap", silent = true, noremap = true, expr = true }
)

--- 新增窗口
kp.set("n", "<leader>sv", "<C-w>v", { desc = "[N] Open Below Window", silent = true })
kp.set("n", "<leader>sh", "<C-w>s", { desc = "[N] Open Up Window", silent = true })
kp.set("n", "<leader>s<Left>", "<C-w><", { desc = "[N] Resize Window to Left", silent = true })
kp.set("n", "<leader>s<Down>", "<C-w>-", { desc = "[N] Resize Window to Below", silent = true })
kp.set("n", "<leader>s<Up>", "<C-w>+", { desc = "[N] Resize Window to Up", silent = true })
kp.set("n", "<leader>s<Right>", "<C-w>>", { desc = "[N] Resize Window to Right", silent = true })

--- toggle cursorcolumn
kp.set("n", "<leader>cco", "<cmd>lua vim.opt.cursorcolumn=true<cr>", { desc = "[N] CursorColumn On", silent = true })
kp.set("n", "<leader>ccn", "<cmd>lua vim.opt.cursorcolumn=false<cr>", { desc = "[N] CursorColumn Off", silent = true })

--- 取消高亮
kp.set("n", "<leader>nh", "<Cmd>nohl<CR>", { desc = "[N] No Highlight", silent = true })

--- 复制行内容
kp.set("n", "<leader>yb", "y^", { desc = "[Yank] Copy from cursor to the begin", silent = true }) -- 复制光标到行开头的内容
kp.set("n", "<leader>ye", "y$", { desc = "[Yank] Copy from cursor to the end", silent = true }) -- 复制光标到行结尾的内容

--- 设置光标所在行的包裹状态
kp.set("n", "<A-z>", "<Cmd>set wrap!<CR>", { desc = "[Wrap] Set the stastic of wrap", silent = true })

--- 全局替换文本
kp.set("n", "<leader>rwg", [[:%s/\<<C-R><C-W>\>//g<Left><Left>]], { desc = "[N] Replace word globally", silent = true })

--- 当前行替换文本
kp.set(
	"n",
	"<leader>rwl",
	[[:s/\<<C-R><C-W>\>//g<Left><Left>]],
	{ desc = "[N] Replace word on current line", silent = true }
)

--- 诊断信息
kp.set("n", "<leader>gn", function()
	vim.diagnostic.goto_next()
end, { desc = "[N] Diagnostic", silent = true })

-- 临时界面
kp.set("n", "<leader>nf", "<Cmd>enew<CR>", { desc = "[N] New Scratch File", silent = true })

-- 跳转定义
kp.set("n", "<leader>hi", "<C-]>", { desc = "[N] Go to Definition", silent = true })
kp.set("n", "<leader>ho", "<C-o>", { desc = "[N] Back from Definition", silent = true })

----------------- 插件 ------------------------------
--- Lazy
kp.set("n", "<leader>lz", "<Cmd>Lazy<CR>", { silent = true, desc = "Open Lazy" })

--- nvim-tree
kp.set("n", "<leader>E", "<Cmd>NvimTreeToggle<CR>", { silent = true, desc = "Open/Close NvimTree" })

--- bufferline
kp.set(
	"n",
	"<leader>bl",
	"<Cmd>lua require('bufferline').setup()<CR>",
	{ desc = "[Buffers] Open BufferLine", silent = true }
)
kp.set("n", "<leader>b]", "<Cmd>bnext<CR>", { silent = true, desc = "[Buffers] Move to next Buffer" }) -- 跳转至下一个标签页
kp.set("n", "L", "<Cmd>bnext<CR>", { silent = true, desc = "[Buffers] Move to next Buffer" }) -- 跳转至下一个标签页
kp.set("n", "<leader>b[", "<Cmd>bprevious<CR>", { silent = true, desc = "[Buffers] Move to previous Buffer" }) -- 跳转至上一个标签页
kp.set("n", "H", "<Cmd>bprevious<CR>", { silent = true, desc = "[Buffers] Move to previous Buffer" }) -- 跳转至上一个标签页
kp.set("n", "<leader>bp", "<Cmd>BufferLinePick<CR>", { silent = true, desc = "[Buffers] Pick Buffers" }) -- 选择标签页
kp.set("n", "<leader>bD", "<Cmd>bdelete<CR>", { silent = true, desc = "[Buffers] Delete Buffer" }) -- 删除标签页

--- hop
kp.set("n", "<leader>hpw", "<Cmd>HopWord<CR>", { silent = true, desc = "[Hop] Word" }) -- 跳转字词
kp.set("n", "<leader>hpc", "<Cmd>HopChar1<CR>", { silent = true, desc = "[Hop] 1 Char" }) -- 跳转单个字词
kp.set("n", "<leader>hpC", "<Cmd>HopChar2<CR>", { silent = true, desc = "[Hop] 2 Char" }) -- 跳转单个字词
kp.set("n", "<leader>hpp", "<Cmd>HopPattern<CR>", { silent = true, desc = "[Hop] Global Pattern" }) -- 全局跳转
kp.set("n", "<leader>hpl", "<Cmd>HopLine<CR>", { silent = true, desc = "[Hop] Line Start" }) -- 跳转行首
kp.set("n", "<leader>hps", "<Cmd>HopLineStart<CR>", { silent = true, desc = "[Hop] Line Start with Char" }) -- 跳转无空白行首
kp.set("n", "<leader>hpn", "<Cmd>HopNodes<CR>", { silent = true, desc = "[Hop] Nodes" }) -- 跳转段落

-- telescope
--kp.set("n", "<leader>ff", ":Telescope find_files<CR>", { silent = true }) -- 查找文件名
kp.set("n", "<leader>fg", "<Cmd>Telescope live_grep<CR>", { silent = true }) -- 查找内容
kp.set("n", "<leader>fb", "<Cmd>Telescope buffers<CR>", { silent = true }) -- 查找标签页
--kp.set("n", "<leader>fh", ":Telescope help_tags<CR>", { silent = true }) -- 帮助提示
kp.set("n", "<leader>fc", "<Cmd>Telescope colorscheme<CR>", { silent = true }) -- 预览主题颜色
kp.set("n", "<leader>fo", "<Cmd>Telescope oldfiles<CR>", { silent = true }) -- 查找历史文件
kp.set("n", "<leader>fp", "<Cmd>Telescope git_files<CR>", { silent = true }) -- 查找git提交

-- snacks(for keymaps,see snacks.lua)
kp.set("n", "<leader>sd", "<Cmd>lua Snacks.dashboard()<CR>", { desc = "[Snacks] Open Dashboard" }, { silent = true })
kp.set(
	"n",
	"<leader>scs",
	"<Cmd>lua Snacks.picker.colorschemes()<CR>",
	{ desc = "[Snacks] Colorschemes" },
	{ silent = true }
)

-- 终端设置
kp.set(
	{ "n", "x" },
	-- "<A-->",
	"<leader>th",
	"<Cmd>exe winheight(0)/3.'split' | term<CR>",
	{ silent = true, desc = "[Term] Open Bottom Terminal" }
)
kp.set(
	{ "n", "x" },
	-- "<A-\\>",
	"<leader>tv",
	"<Cmd>exe winheight(0)/2.'vsplit' | term<CR>",
	{ silent = true, desc = "[Term] Open Right Side Terminal" }
)
kp.set(
	{ "n", "x" },
	"<leader><F7>",
	"<Cmd>exe winheight(0)/3.'split' | term python %<CR>",
	{ silent = true, desc = "[Term] Run Python File in Bottom Terminal" }
)
kp.set(
	{ "n", "x" },
	"<leader><F5>",
	"<Cmd>exe winheight(0)/2.'vsplit' | term python %<CR>",
	{ silent = true, desc = "[Term] Run Python File in Right Side Terminal" }
)

-- showkeys
kp.set({ "n", "i", "v" }, "<leader>ks", "<Cmd>ShowkeysToggle<CR>", { desc = "Show Keys", silent = true })

-- open mini files
kp.set("n", "<leader>mf", "<Cmd>lua MiniFiles.open()<CR>", { silent = true, desc = "Open MiniFiles" })

-- markdown-preview
-- kp.set(
-- 	"n",
-- 	"<leader>mP",
-- 	"<Cmd>MarkdownPreviewToggle<CR>",
-- 	{ desc = "[MDPreview] Open MD File Preview in Webviewer", silent = true }
-- )

-- open keymaps.lua
kp.set(
	"n",
	"<leader>km",
	"<Cmd>e ~/.config/nvim/lua/core/keymaps.lua<CR>",
	{ desc = "Open keymaps.lua File", silent = true }
)

-- open options.lua
kp.set(
	"n",
	"<leader>fo",
	"<Cmd>e ~/.config/nvim/lua/core/options.lua<CR>",
	{ desc = "Open options.lua File", silent = true }
)

-- nvim-colorizer
kp.set("n", "<leader>ca", "<Cmd>ColorizerAttachToBuffer<CR>", { silent = true, desc = "[Colorizer] Open" })
kp.set("n", "<leader>cd", "<Cmd>ColorizerDetachFromBuffer<CR>", { silent = true, desc = "[Colorizer] Stop" })
kp.set("n", "<leader>ct", "<Cmd>ColorizerToggle<CR>", { silent = true, desc = "[Colorizer] Toggle" })

-- nvim-highlight-colors
kp.set("n", "<leader>cA", function()
	require("nvim-highlight-colors").turnOn()
end, { silent = true, desc = "[ColorHighlight] On" })
kp.set("n", "<leader>cD", function()
	require("nvim-highlight-colors").turnOff()
end, { silent = true, desc = "[ColorHighlight] Off" })
kp.set("n", "<leader>cT", function()
	require("nvim-highlight-colors").toggle()
end, { silent = true, desc = "[ColorHighlight] Toggle" })

-- which-key
kp.set("n", "<leader>kp", "<Cmd>WhichKey<CR>", { desc = "Which-Key", silent = true })

-- lspconfig
kp.set(
	"n",
	"<leader>gd",
	"<Cmd>lua vim.lsp.buf.definition()<CR>",
	{ desc = "[Lsp] Buf Definition", noremap = true, silent = true }
)

--lspsaga
kp.set("n", "<leader>lr", "<Cmd>Lspsaga rename<CR>", { desc = "[Lspsaga] Rename", silent = true }) -- 变量重命名
kp.set("n", "<leader>lc", "<Cmd>Lspsaga code_action<CR>", { desc = "[Lspsaga] Code Action", silent = true }) -- 提供快速修改
kp.set("n", "<leader>ldg", "<Cmd>Lspsaga goto_definition<CR>", { desc = "[Lspsaga] Go to Definition", silent = true }) -- 跳转到定义处
kp.set("n", "<leader>ldp", "<Cmd>Lspsaga peek_definition<CR>", { desc = "[Lspsaga] Peek Definition", silent = true }) -- new
kp.set(
	"n",
	"<leader>ldl",
	"<Cmd>Lspsaga show_line_diagnostics<CR>",
	{ desc = "[Lspsaga] Show Line Diagnostics", silent = true }
) -- 跳转到定义处
kp.set(
	"n",
	"<leader>ldc",
	"<Cmd>Lspsaga show_cursor_diagnostics<CR>",
	{ desc = "[Lspsaga] Show Cursor Diagnostics", silent = true }
) -- 跳转到定义处
kp.set(
	"n",
	"<leader>ldw",
	"<Cmd>Lspsaga show_workspace_diagnostics<CR>",
	{ desc = "[Lspsaga] Show Workspace Diagnostics", silent = true }
) -- 跳转到定义处
kp.set("n", "<leader>lh", "<Cmd>Lspsaga hover_doc<CR>", { desc = "[Lspsaga] Hover Document", silent = true }) -- 显示帮助文档
kp.set({ "n", "x" }, "<leader>lR", "<Cmd>Lspsaga finder<CR>", { desc = "[Lspsaga] Finder", silent = true }) -- 寻找变量的引用
kp.set(
	"n",
	"<leader>ljn",
	"<Cmd>Lspsaga diagnostic_jump_next<CR>",
	{ desc = "[Lspsaga] Diagnostic Jump Next", silent = true }
) -- 跳转至下一个警告
kp.set(
	"n",
	"<leader>ljp",
	"<Cmd>Lspsaga diagnostic_jump_prev<CR>",
	{ desc = "[Lspsaga] Diagnostic Jump Preview", silent = true }
) -- 跳转至上一个警告
kp.set("n", "<leader>lo", "<Cmd>Lspsaga outline<CR>", { desc = "[Lspsaga] Outline", silent = true }) -- 打开代码结构
kp.set(
	"n",
	"<leader>lp",
	"<Cmd>Lspsaga preview_definition<CR>",
	{ desc = "[Lspsaga] Preview Definition", silent = true }
) --
kp.set("n", "<leader>ls", "<Cmd>Lspsaga signature_help<CR>", { desc = "[Lspsaga] Signature Help", silent = true }) --

-- Gitsigns
kp.set(
	"n",
	"<leader>gs",
	"<Cmd> lua require('gitsigns').stage_hunk()<CR>",
	{ desc = "[Gitsigns] Stage Hunk", silent = true }
)
kp.set(
	"n",
	"<leader>gu",
	"<Cmd> lua require('gitsigns').undo_stage_hunk()<CR>",
	{ desc = "[Gitsigns] Undo Stage Hunk", silent = true }
)
kp.set(
	"n",
	"<leader>gr",
	"<Cmd> lua require('gitsigns').reset_hunk()<CR>",
	{ desc = "[Gitsigns] Reset Hunk", silent = true }
)
kp.set(
	"n",
	"<leader>gp",
	"<Cmd> lua require('gitsigns').preview_hunk()<CR>",
	{ desc = "[Gitsigns] Preview Hunk", silent = true }
)
kp.set(
	"n",
	"<leader>gb",
	"<Cmd> lua require('gitsigns').blame_line()<CR>",
	{ desc = "[Gitsigns] Blame Line", silent = true }
)
--kp.set("n", "<leader>gd", "<Cmd> lua require('gitsigns').diffthis('~1')<CR>", { desc = "[Gitsigns] Diff This", silent = true })
kp.set(
	"n",
	"<leader>gn",
	"<Cmd> lua require('gitsigns').next_hunk()<CR>",
	{ desc = "[Gitsigns] Next Hunk", silent = true }
)

-- nvim-surround
kp.set("n", '<leader>sw"', 'Bi"<Esc>Ea"<Esc>', { desc = '[N-Surr] Add "" Surround Word', silent = true })
kp.set("n", "<leader>sw'", "Bi'<Esc>Ea'<Esc>", { desc = "[N-Surr] Add '' Surround Word", silent = true })
kp.set("n", "<leader>sw<", "Bi<<Esc>Ea><Esc>", { desc = "[N-Surr] Add <> Surround Word", silent = true })
kp.set("n", "<leader>sw(", "Bi(<Esc>Ea)<Esc>", { desc = "[N-Surr] Add () Surround Word", silent = true })
kp.set("n", "<leader>sw[", "Bi[<Esc>Ea]<Esc>", { desc = "[N-Surr] Add [] Surround Word", silent = true })
kp.set("n", "<leader>sw{", "Bi{<Esc>Ea}<Esc>", { desc = "[N-Surr] Add {} Surround Word", silent = true })
kp.set("n", "<leader>sw*", "Bi*<Esc>Ea*<Esc>", { desc = "[N-Surr] Add ** Surround Word", silent = true })
kp.set("n", '<leader>sl"', '^i"<Esc>$a"<Esc>', { desc = '[N-Surr] Add "" Surround Line', silent = true })
kp.set("n", "<leader>sl'", "^i'<Esc>$a'<Esc>", { desc = "[N-Surr] Add '' Surround Line", silent = true })
kp.set("n", "<leader>sl<", "^i<<Esc>$a><Esc>", { desc = "[N-Surr] Add <> Surround Line", silent = true })
kp.set("n", "<leader>sl(", "^i(<Esc>$a)<Esc>", { desc = "[N-Surr] Add () Surround Line", silent = true })
kp.set("n", "<leader>sl[", "^i[<Esc>$a]<Esc>", { desc = "[N-Surr] Add [] Surround Line", silent = true })
kp.set("n", "<leader>sl{", "^i{<Esc>$a}<Esc>", { desc = "[N-Surr] Add {} Surround Line", silent = true })
kp.set("n", "<leader>sl*", "^i*<Esc>$a*<Esc>", { desc = "[N-Surr] Add ** Surround Line", silent = true })

-- avante
kp.set("n", "<leader>aam", "<Cmd>AvanteModels<CR>", { desc = "[Avante] Choose Models", silent = true })

-- venv-select
kp.set("n", "<leader>vf", "<cmd>VenvSelect<cr>", { desc = "[Venv] Find and Select", silent = true }) -- Open picker on keymap

-- nvim-scrollbar
kp.set("n", "<leader>sco", "<cmd>ScrollbarToggle<cr>", { desc = "[Scrollbar] Toggle", silent = true })
