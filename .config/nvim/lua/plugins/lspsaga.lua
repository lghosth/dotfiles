-- =====================================================================
-- LSP UI 增强：lspsaga
-- =====================================================================

return {
    "nvimdev/lspsaga.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons",
    },
    event = "LspAttach",
    config = function()
        require("lspsaga").setup({
            ui = {
                border = "rounded",
            },
            lightbulb = {
                enable = false,   -- 关闭灯泡图标（减少干扰）
            },
            symbol_in_winbar = {
                enable = true,    -- 面包屑导航
            },
            outline = {
                layout = "float", -- 浮动大纲
            },
        })

        -- 用 lspsaga 覆盖部分 LSP 快捷键（UI 更好）
        local map = vim.keymap.set
        map("n", "K",          "<cmd>Lspsaga hover_doc<CR>",        { desc = "LSP: 悬浮文档" })
        map("n", "<leader>ca", "<cmd>Lspsaga code_action<CR>",      { desc = "LSP: 代码操作" })
        map("n", "<leader>cr", "<cmd>Lspsaga rename<CR>",           { desc = "LSP: 重命名" })
        map("n", "<leader>co", "<cmd>Lspsaga outline<CR>",          { desc = "LSP: 代码大纲" })
        map("n", "gd",         "<cmd>Lspsaga goto_definition<CR>",  { desc = "LSP: 跳转定义" })
        map("n", "gp",         "<cmd>Lspsaga peek_definition<CR>",  { desc = "LSP: 预览定义" })
        map("n", "[d",         "<cmd>Lspsaga diagnostic_jump_prev<CR>", { desc = "LSP: 上一个诊断" })
        map("n", "]d",         "<cmd>Lspsaga diagnostic_jump_next<CR>", { desc = "LSP: 下一个诊断" })
    end,
}
