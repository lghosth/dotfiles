-- =====================================================================
-- Buffer 标签栏：bufferline
-- =====================================================================

return {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    config = function()
        require("bufferline").setup({
            highlights = require("catppuccin.special.bufferline").get_theme(),
            options = {
                mode = "buffers",
                diagnostics = "nvim_lsp",         -- 显示 LSP 诊断计数
                always_show_bufferline = false,    -- 只有多个 buffer 时才显示
                show_buffer_close_icons = false,
                show_close_icon = false,
                separator_style = "thin",
                offsets = {
                    {
                        filetype = "NvimTree",
                        text = "文件浏览器",
                        highlight = "Directory",
                        separator = true,
                    },
                },
            },
        })
    end,
}
