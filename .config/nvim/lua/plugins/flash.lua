-- =====================================================================
-- 快速跳转：flash.nvim
-- =====================================================================

return {
    "folke/flash.nvim",
    event = "VeryLazy",
    keys = {
        { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash 跳转" },
        { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter 选择" },
    },
    opts = {},
}
