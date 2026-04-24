-- =====================================================================
-- 文件浏览器：nvim-tree
-- =====================================================================

return {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
        { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "文件浏览器" },
    },
    config = function()
        require("nvim-tree").setup({
            filters = {
                dotfiles = false,           -- 显示隐藏文件
                custom = { ".git", "node_modules", "__pycache__", ".venv" },
            },
            view = {
                width = 30,
                side = "left",
            },
            renderer = {
                group_empty = true,         -- 合并空目录
                highlight_git = true,
                icons = {
                    show = {
                        file = true,
                        folder = true,
                        folder_arrow = true,
                        git = true,
                    },
                },
            },
            update_focused_file = {
                enable = true,              -- 自动定位当前文件
            },
            git = {
                enable = true,
                ignore = false,             -- 不隐藏 gitignored 文件
            },
        })
    end,
}
