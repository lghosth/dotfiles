-- =====================================================================
-- TODO 高亮：todo-comments
-- =====================================================================

return {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
    keys = {
        { "]t", function() require("todo-comments").jump_next() end, desc = "下一个 TODO" },
        { "[t", function() require("todo-comments").jump_prev() end, desc = "上一个 TODO" },
        { "<leader>ft", "<cmd>TodoFzfLua<CR>", desc = "搜索 TODO" },
    },
}
