-- =====================================================================
-- 缩进参考线：indent-blankline
-- =====================================================================

return {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
        indent = {
            char = "│",           -- 缩进线字符
        },
        scope = {
            enabled = true,       -- 高亮当前作用域
            show_start = false,
        },
        exclude = {
            filetypes = { "help", "alpha", "lazy", "NvimTree", "mason" },
        },
    },
}
