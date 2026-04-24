-- =====================================================================
-- 代码格式化：conform.nvim
-- =====================================================================

return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
        {
            "<leader>cf",
            function()
                require("conform").format({ async = true, lsp_fallback = true })
            end,
            desc = "格式化代码",
        },
    },
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                python = { "isort", "black" },   -- 先排序导入，再格式化
                lua = { "stylua" },
                bash = { "shfmt" },
                sh = { "shfmt" },
                json = { "prettier" },
                yaml = { "prettier" },
                markdown = { "prettier" },
                javascript = { "prettier" },
                typescript = { "prettier" },
                html = { "prettier" },
                css = { "prettier" },
            },
            -- 保存时自动格式化（默认关闭，按需开启）
            -- format_on_save = {
            --     timeout_ms = 3000,
            --     lsp_fallback = true,
            -- },
        })
    end,
}
