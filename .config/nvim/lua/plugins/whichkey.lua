-- =====================================================================
-- 快捷键提示：which-key
-- =====================================================================

return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
        local wk = require("which-key")
        wk.setup({
            win = {
                border = "rounded",
            },
        })
        -- 注册快捷键分组名称
        wk.add({
            { "<leader>b", group = "Buffer" },
            { "<leader>c", group = "代码" },
            { "<leader>f", group = "搜索" },
            { "<leader>g", group = "Git" },
            { "<leader>l", group = "LSP" },
        })
    end,
}
