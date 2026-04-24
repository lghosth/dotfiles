-- =====================================================================
-- 代码检查：nvim-lint
-- =====================================================================

return {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
        local lint = require("lint")

        lint.linters_by_ft = {
            python = { "ruff" },       -- ruff 速度远快于 flake8/pylint
            bash = { "shellcheck" },
            sh = { "shellcheck" },
        }

        -- 保存和读取文件时自动检查
        vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
            group = vim.api.nvim_create_augroup("NvimLint", { clear = true }),
            callback = function()
                lint.try_lint()
            end,
        })
    end,
}
