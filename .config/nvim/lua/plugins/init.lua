-- =====================================================================
-- lazy.nvim 引导 + 插件加载器
-- =====================================================================

-- lazy.nvim 自动安装
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- 加载所有插件模块
require("lazy").setup({
    require("plugins.theme"),
    require("plugins.lualine"),
    require("plugins.bufferline"),
    require("plugins.nvimtree"),
    require("plugins.fzf"),
    require("plugins.treesitter"),
    require("plugins.mason"),
    require("plugins.lspsaga"),
    require("plugins.blink"),
    require("plugins.conform"),
    require("plugins.lint"),
    require("plugins.git"),
    require("plugins.flash"),
    require("plugins.comment"),
    require("plugins.indent"),
    require("plugins.whichkey"),
    require("plugins.toggleterm"),
    require("plugins.todo"),
    require("plugins.tmux"),
    require("plugins.alpha"),
}, {
    -- lazy.nvim 自身配置
    ui = {
        border = "rounded",
        icons = {
            cmd = " ",
            config = "",
            event = " ",
            ft = " ",
            init = " ",
            keys = " ",
            plugin = " ",
            runtime = " ",
            require = "󰢱 ",
            source = " ",
            start = " ",
            task = "✔ ",
            lazy = "󰒲 ",
        },
    },
    checker = {
        enabled = false,  -- 不自动检查更新（SSH 环境节省带宽）
    },
    performance = {
        rtp = {
            disabled_plugins = {
                "gzip",
                "matchit",
                "matchparen",
                "netrwPlugin",
                "tarPlugin",
                "tohtml",
                "tutor",
                "zipPlugin",
            },
        },
    },
})
