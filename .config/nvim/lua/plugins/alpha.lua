-- =====================================================================
-- 启动页：alpha-nvim
-- =====================================================================

return {
    "goolord/alpha-nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VimEnter",
    config = function()
        local alpha = require("alpha")
        local dashboard = require("alpha.themes.dashboard")

        -- ASCII Art 标题
        dashboard.section.header.val = {
            "                                                     ",
            "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
            "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
            "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
            "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
            "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
            "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
            "                                                     ",
        }

        -- 快捷按钮
        dashboard.section.buttons.val = {
            dashboard.button("f", "  搜索文件",    "<cmd>FzfLua files<CR>"),
            dashboard.button("r", "  最近文件",    "<cmd>FzfLua oldfiles<CR>"),
            dashboard.button("g", "  全文搜索",    "<cmd>FzfLua live_grep<CR>"),
            dashboard.button("e", "  新建文件",    "<cmd>ene<CR>"),
            dashboard.button("c", "  配置文件",    "<cmd>e $MYVIMRC<CR>"),
            dashboard.button("l", "󰒲  插件管理",    "<cmd>Lazy<CR>"),
            dashboard.button("q", "  退出",        "<cmd>qa<CR>"),
        }

        -- 页脚
        dashboard.section.footer.val = function()
            local stats = require("lazy").stats()
            return "⚡ Neovim 加载了 " .. stats.loaded .. "/" .. stats.count .. " 个插件"
        end

        alpha.setup(dashboard.opts)

        -- 打开 Lazy 后刷新页脚
        vim.api.nvim_create_autocmd("User", {
            pattern = "LazyVimStarted",
            callback = function()
                pcall(vim.cmd, "AlphaRedraw")
            end,
        })
    end,
}
