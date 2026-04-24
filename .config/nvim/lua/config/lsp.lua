-- =====================================================================
-- LSP 通用配置（on_attach + capabilities）
-- =====================================================================

-- LSP 连接后的快捷键绑定
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("LspKeymaps", { clear = true }),
    callback = function(event)
        local map = function(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
        end

        -- 跳转（gd/K/<leader>ca/<leader>cr/[d/]d 由 lspsaga 全局覆盖，此处不重复绑定）
        map("gD", vim.lsp.buf.declaration, "跳转到声明")
        map("gi", vim.lsp.buf.implementation, "跳转到实现")
        map("gr", vim.lsp.buf.references, "查找引用")
        map("gt", vim.lsp.buf.type_definition, "跳转到类型定义")

        -- 信息 (Nvim 0.12+: 通过参数传递浮窗选项)
        map("<leader>k", function() vim.lsp.buf.signature_help({ border = "rounded" }) end, "签名帮助")

        -- 诊断 (Nvim 0.12+: 使用 vim.diagnostic.jump 替代已废弃的 goto_prev/next)
        map("<leader>cd", vim.diagnostic.open_float, "行内诊断详情")
    end,
})
