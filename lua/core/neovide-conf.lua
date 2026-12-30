-- Newer neovide (gui) config in nvim-0.12
local opt = vim.opt

if vim.g.neovide then
	-- font config
	opt.guifont = "JetBrainsMono Nerd Font:h8:b,Maple Mono NF CN:h8:b" --:b(bold) :i(italic)
	--Test Gamma and Contrast
	vim.g.neovide_text_gamma = 1.0
	vim.g.neovide_text_contrast = 1.0
	-- 没有空闲
	vim.g.neovide_no_idle = true
	-- 退出需要确认
	vim.g.neovide_confirm_quit = false
	-- 是否全屏
	vim.g.neovide_fullscreem = false
	-- 记住之前窗口大小
	vim.g.neovide_remember_window_size = true
	----- 光标动画
	-- 光标动画长度设置
	vim.g.neovide_cursor_animation_length = 0.140 -- 0.150
	-- 光标短动画长度设置
	vim.g.neovide_cursor_short_animation_length = 0.02 -- 0.004
	-- 光标动画轨迹大小
	vim.g.neovide_cursor_trail_size = 0.7 -- 0.0~1.0:数值越大轨迹越长
	-- 光标动画抗锯齿
	vim.g.neovide_cursor_antialiasing = false -- false:禁用
	-- 光标动画显示
	-- 输入模式
	vim.g.neovide_cursor_animate_in_insert_mode = true -- true:显示
	-- 命令行模式
	vim.g.neovide_cursor_animate_command_line = true -- true:显示
	-- 未聚焦时光标轮廓宽度
	vim.g.neovide_cursor_unfocused_outline_width = 0.125 -- 建议小于0.5/0:光标不可见
	-- 光标轨迹尾部动画类型
	-- "": 无尾迹动画
	-- "railgun": 轨道炮(低延迟，短尾迹)
	-- "torpedo": 鱼雷(高延迟，长尾迹)
	-- "pixiedust": 精灵尘(低延迟，细小尾迹)
	-- "sonicboom": 音爆(圆形填充，仅输入模式)
	-- "ripple": 脉冲(圆形轮廓，仅输入模式)
	-- "wireframe": 线框(方形轮廓，仅输入模式)
	vim.g.neovide_cursor_vfx_mode = "railgun"
	-- 尾迹粒子透明度
	vim.g.neovide_cursor_vfx_opacity = 160.0 -- 0.0~200.0
	-- 粒子动画时间
	vim.g.neovide_cursor_vfx_particle_lifetime = 0.8 -- 存在时间
	vim.g.neovide_cursor_vfx_particle_highlight_lifetime = 0.2 -- 高光存在时间
	-- 粒子密度
	vim.g.neovide_cursor_vfx_particle_density = 0.7 -- 0.7
	-- 粒子速度(像素/秒)
	vim.g.neovide_cursor_vfx_particle_speed = 6.0
	-- raligun模式下粒子设置
	-- 粒子之间相互作用程度
	vim.g.neovide_cursor_vfx_particle_phase = 0.5 --1.5; 越高，粒子相互作用程度越大
	-- 粒子旋转速度
	vim.g.neovide_cursor_vfx_particle_curl = 0.8 --1.0 数值越大，粒子实际移动和看起来的粒子数量越少
	------ 背景设计
	-- 设置透明背景
	vim.g.neovide_opacity = 0.9
	vim.g.neovide_normal_opacity = 0.9
	vim.g.neovide_floating_opacity = 0.9
	-- 背景主题
	vim.g.neovide_theme = "dark" -- light,dark,auto
	-- 屏幕刷新率
	vim.g.neovide_refresh_rate = 50 -- 最高60
	-- 空闲时屏幕刷新率
	vim.g.neovide_refresh_rate_idle = 5 -- 最高60
	-- 填充界面与边框之间的空间
	vim.g.neovide_padding_top = 2 -- 5
	vim.g.neovide_padding_bottom = 2 -- 5
	vim.g.neovide_padding_right = 2 -- 5
	vim.g.neovide_padding_left = 2 -- 5
	-- 模糊半径
	vim.g.neovide_floating_blur = true
	vim.g.neovide_floating_blur_amount_x = 1.0
	vim.g.neovide_floating_blur_amount_y = 1.0
	-- 浮动阴影
	vim.g.neovide_floating_shadow = true -- 允许浮动窗口的阴影边框
	vim.g.neovide_floating_z_height = 16 -- 设置虚拟高度
	vim.g.neovide_light_angle_degrees = 45 -- 设置与投射光源的屏幕法线的角度
	vim.g.neovide_light_radius = 5 -- 设置投射光源的半径
	-- 圆角半径
	vim.g.neovide_floating_corner_radius = 0.0 -- 0.0~1.0, 0.0为禁用
	-- 动画时间
	vim.g.neovide_position_animation_length = 0.1 -- 位置动画长度，确定窗口从一个位置到另一个位置所需时间/秒
	vim.g.neovide_scroll_animation_length = 0.1 -- 滚动动画长度/秒
	-- 输入时隐藏鼠标
	vim.g.neovide_hide_mouse_when_typing = true -- true:隐藏/false:显示
	-- 启用分析器
	vim.g.neovide_profiler = false -- true:左上角显示帧率时间图
end
