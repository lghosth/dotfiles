-- =====================================================================
-- 主题：catppuccin
-- =====================================================================

return {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,    -- 主题必须立即加载
    priority = 1000, -- 确保最先加载
    config = function()
        require("catppuccin").setup({
            flavour = "mocha",           -- latte / frappe / macchiato / mocha
            transparent_background = false, -- SSH 远程兼容性考虑，关闭透明
            term_colors = true,
            no_italic = false,
            no_bold = false,
            styles = {
                comments = { "italic" },
                conditionals = { "italic" },
                keywords = { "italic" },
                functions = {},
                variables = {},
            },
            integrations = {
                bufferline = false, -- bufferline.lua 中显式调用 get_theme()
                cmp = true,
                gitsigns = true,
                nvimtree = true,
                treesitter = true,
                flash = true,
                indent_blankline = { enabled = true },
                lsp_saga = true,
                mason = true,
                native_lsp = {
                    enabled = true,
                    underlines = {
                        errors = { "underline" },
                        hints = { "underline" },
                        warnings = { "underline" },
                        information = { "underline" },
                    },
                },
                which_key = true,
            },
        })
        vim.cmd.colorscheme("catppuccin")
    end,
}
