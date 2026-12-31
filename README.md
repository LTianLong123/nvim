# My Neovim Config on Linux

本人在**Debian13**系统上的neovim配置文件，仅用于本人保存和使用。

本人使用的版本：**0.12.7**
适配Neovim版本: **0.12.x**

> **Bug ready to fix：由于treesitter解析与rainbow-delimiters插件解析存在冲突，暂时设置lua和vim文件禁用彩虹括号插件，直到该插件修复漏洞.**

## 文件结构

- [init.lua](./init.lua): 加载根文件
- colors/: 自定义颜色主题文件目录
  - [personal-theme.lua](./colors/personal-theme.lua): 自定义颜色主题
- lua/: 配置结构文件夹
  - core/: 核心配置文件夹
    - [autocmds.lua](./lua/core/autocmds.lua): 自定义命令
    - [floaterm.lua](./lua/core/floaterm.lua): 浮动终端
    - [folder.lua](./lua/core/folder.lua): 代码折叠
    - [keymaps-md.lua](./lua/core/keymaps-md.lua): markdown文件自定义快捷键
    - [keymaps-py.lua](./lua/core/keymaps-py.lua): python文件自定义快捷键
    - [keymaps.lua](./lua/core/keymaps.lua): 全局快捷键
    - [options.lua](./lua/core/options.lua): 全局配置
    - [neovide-conf.lua](./lua/core/neovide-conf.lua): neovide配置（neovim图形化界面）
  - config/: 插件管理器文件夹
    - [plug-setup.lua](./lua/config/plug-setup.lua): lazy.nvim插件管理器配置
  - plugins/: 插件配置
    - [ai.lua](./lua/plugins/ai.lua): AI编程相关插件
    - [coding.lua](./lua/plugins/coding.lua): 一般编辑文件和编程相关插件
    - [database.lua](./lua/plugins/database.lua): 数据库相关插件
    - [debug.lua](./lua/plugins/debug.lua): 代码调试相关插件
    - [decoration.lua](./lua/plugins/decoration.lua): 编辑界面装饰和样式相关插件
    - [flutter-tools.lua](./lua/plugins/flutter-tools.lua):
      flutter编程开发相关插件
    - [lsp.lua](./lua/plugins/lsp.lua): lsp语言服务相关插件
    - [py-tools.lua](./lua/plugins/py-tools.lua): python编程开发相关插件
    - [snacks.lua](./lua/plugins/snacks.lua): snacks插件集
    - [themes.lua](./lua/plugins/themes.lua): 配色主题相关插件
    - [treesitter.lua](./lua/plugins/treesitter.lua): treesitter相关插件
    - [ts-tools.lua](./lua/plugins/ts-tools.lua): typescript开发相关插件
    - [ui.lua](./lua/plugins/ui.lua): neovim界面样式相关插件
