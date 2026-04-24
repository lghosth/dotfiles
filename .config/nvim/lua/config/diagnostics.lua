-- =====================================================================
-- 诊断显示配置
-- =====================================================================

-- 诊断显示行为 (Nvim 0.10+: signs.text 替代 vim.fn.sign_define)
vim.diagnostic.config({
    virtual_text = {
        prefix = "●",       -- 虚拟文本前缀
        spacing = 4,
    },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "",
            [vim.diagnostic.severity.WARN]  = "",
            [vim.diagnostic.severity.HINT]  = "󰌵",
            [vim.diagnostic.severity.INFO]  = "",
        },
    },
    underline = true,
    update_in_insert = false, -- 插入模式不更新（减少干扰）
    severity_sort = true,     -- 按严重程度排序
    float = {
        border = "rounded",
        source = true,        -- 显示来源
    },
})

-- 浮窗边框样式由 lsp.lua 在调用时传入 { border = "rounded" }
