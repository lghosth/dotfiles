-- =====================================================================
-- tmux 无缝导航：vim-tmux-navigator
-- Ctrl+hjkl 在 nvim 分屏和 tmux pane 间无缝切换
-- =====================================================================

return {
    "christoomey/vim-tmux-navigator",
    event = "VeryLazy",
    keys = {
        { "<C-h>", "<cmd>TmuxNavigateLeft<CR>",  desc = "导航到左侧窗格" },
        { "<C-j>", "<cmd>TmuxNavigateDown<CR>",  desc = "导航到下方窗格" },
        { "<C-k>", "<cmd>TmuxNavigateUp<CR>",    desc = "导航到上方窗格" },
        { "<C-l>", "<cmd>TmuxNavigateRight<CR>", desc = "导航到右侧窗格" },
    },
}
