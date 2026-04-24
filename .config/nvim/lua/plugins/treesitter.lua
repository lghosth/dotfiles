-- =====================================================================
-- 语法高亮：treesitter
-- Neovim 0.12 内置 treesitter，nvim-treesitter 负责解析器安装管理
-- =====================================================================

-- 需要自动安装的语言解析器列表
local ensure_installed = {
    "python", "lua", "bash", "json", "yaml", "toml",
    "markdown", "markdown_inline", "vim", "vimdoc",
    "html", "css", "javascript", "typescript",
    "regex", "diff", "gitcommit",
}

return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
        -- 自动安装缺失的解析器
        local installed = require("nvim-treesitter.config").get_installed("parsers")
        local to_install = vim.tbl_filter(function(lang)
            return not vim.list_contains(installed, lang)
        end, ensure_installed)

        if #to_install > 0 then
            vim.cmd("TSInstall " .. table.concat(to_install, " "))
        end

        -- Nvim 0.12: 对有解析器的文件类型自动启用 treesitter 高亮
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true }),
            callback = function(ev)
                local lang = vim.treesitter.language.get_lang(ev.match) or ev.match
                if pcall(vim.treesitter.language.add, lang) then
                    pcall(vim.treesitter.start, ev.buf, lang)
                end
            end,
        })
    end,
}
