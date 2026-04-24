-- =====================================================================
-- 编辑器选项
-- =====================================================================

local opt = vim.opt
local g = vim.g

-- Leader 键设置（必须在加载插件之前）
g.mapleader = " "
g.maplocalleader = " "

-- 禁用内置文件浏览器（使用 nvim-tree 替代）
g.loaded_netrw = 1
g.loaded_netrwPlugin = 1

-- Nerd Font 支持
g.have_nerd_font = true

-- =====================================================================
-- 显示
-- =====================================================================
opt.number = true              -- 显示行号
-- opt.relativenumber = true   -- 相对行号（按需开启）
opt.cursorline = true          -- 高亮当前行
opt.termguicolors = true       -- 24 位真彩色
opt.signcolumn = "yes"         -- 始终显示符号列（避免文本跳动）
opt.showmode = false           -- 不显示模式（lualine 已接管）
opt.wrap = true                -- 自动换行
opt.linebreak = true           -- 在单词边界换行
opt.laststatus = 3             -- 全局状态栏

-- =====================================================================
-- 缩进
-- =====================================================================
opt.expandtab = true           -- Tab 转空格
opt.tabstop = 4                -- Tab 宽度 4
opt.shiftwidth = 4             -- 自动缩进宽度 4
opt.softtabstop = 4
opt.smartindent = true         -- 智能缩进
opt.breakindent = true         -- 换行时保持缩进

-- =====================================================================
-- 搜索
-- =====================================================================
opt.ignorecase = true          -- 搜索忽略大小写
opt.smartcase = true           -- 包含大写时区分大小写
opt.incsearch = true           -- 实时搜索
opt.hlsearch = true            -- 高亮搜索结果
opt.grepprg = "rg --vimgrep"  -- 使用 ripgrep
opt.grepformat = "%f:%l:%c:%m"

-- =====================================================================
-- 文件处理
-- =====================================================================
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"
opt.backup = false             -- 禁用备份
opt.writebackup = false
opt.swapfile = false           -- 禁用 swap
opt.undofile = true            -- 持久化撤销历史
opt.autoread = true            -- 外部修改自动重载

-- =====================================================================
-- 编辑体验
-- =====================================================================
opt.mouse = "a"                -- 启用鼠标
opt.clipboard = "unnamedplus"  -- 系统剪贴板集成
opt.scrolloff = 5              -- 光标上下保留 5 行
opt.sidescrolloff = 8          -- 光标左右保留 8 列
opt.splitright = true          -- 水平分屏在右侧
opt.splitbelow = true          -- 垂直分屏在下方
opt.pumheight = 10             -- 补全菜单最大高度
opt.completeopt = "menuone,noselect"
opt.hidden = true              -- 允许切换未保存的 buffer
opt.updatetime = 250           -- 更快的 CursorHold 触发
opt.timeoutlen = 300           -- 快捷键等待时间
opt.backspace = "indent,eol,start"
opt.wildmenu = true            -- 命令行补全增强

-- 大文件检测阈值
g.bigfile_size = 1024 * 1024 * 1.5  -- 1.5MB
