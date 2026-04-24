-- =====================================================================
-- 模糊搜索：fzf-lua
-- =====================================================================

return {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
        { "<leader>ff", "<cmd>FzfLua files<CR>",           desc = "搜索文件" },
        { "<leader>fg", "<cmd>FzfLua live_grep<CR>",       desc = "全文搜索" },
        { "<leader>fb", "<cmd>FzfLua buffers<CR>",         desc = "搜索 Buffer" },
        { "<leader>fh", "<cmd>FzfLua help_tags<CR>",       desc = "搜索帮助" },
        { "<leader>fr", "<cmd>FzfLua oldfiles<CR>",        desc = "最近文件" },
        { "<leader>fw", "<cmd>FzfLua grep_cword<CR>",      desc = "搜索光标下单词" },
        { "<leader>fd", "<cmd>FzfLua diagnostics_document<CR>", desc = "文件诊断" },
        { "<leader>fp", "<cmd>FzfLua diagnostics_workspace<CR>", desc = "工作区诊断" },
    },
    config = function()
        require("fzf-lua").setup({
            winopts = {
                height = 0.7,
                width = 0.7,
                border = "rounded",
                preview = {
                    horizontal = "right:60%",
                    wrap = "wrap",
                },
            },
        })
    end,
}
