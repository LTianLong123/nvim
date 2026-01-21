-- markdown文件预览
return {
	--install with yarn or npm
	"iamcco/markdown-preview.nvim",
	cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
	build = "cd app && yarn install",
	init = function()
		vim.g.mkdp_filetypes = { "markdown" }
		--vim.g.mkdp_browser = "C:/Program Files/Google/Chrome/Application/chrome.exe"
		vim.g.mkdp_auto_start = 0 -- 进入markdown文件时自动打开预览
		vim.g.mkdp_auto_close = 1 -- 离开markdown缓冲区时自动关闭预览
		vim.g.mkdp_refresh_slow = 1 -- 设置为1时只有保存时刷新预览
		vim.g.mkdp_command_for_global = 0 -- 允许在非markdown缓冲区使用命令
		vim.g.mkdp_open_to_the_world = 0 -- 设置为1时允许外部网络访问预览页面
		vim.g.mkdp_open_ip = "" -- 自定义打开预览页面的IP
		vim.g.mkdp_port = "" -- 自定义端口 (默认随机)
		vim.g.mkdp_page_title = "${name}" -- 预览页面标题
		vim.g.mkdp_theme = "dark" -- 预览主题 (dark/light)
		-- markdown预览主题css配置文件绝对路径: /home/ltianlong123/path/to/file/markdown.css
		vim.g.mkdp_markdown_css = "~/.config/markdown_hl/github-dark.css"

		-- markdown高亮主题css配置文件绝对路径: /home/ltianlong123/path/to/file/highlight.css
		vim.g.mkdp_highlight_css = ""
	end,
	ft = { "markdown" },
}
