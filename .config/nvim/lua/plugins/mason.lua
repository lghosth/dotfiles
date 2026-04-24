-- =====================================================================
-- LSP 服务器管理：mason + mason-lspconfig
-- 使用 Neovim 0.11+ 原生 vim.lsp.config API（替代已废弃的 lspconfig）
-- =====================================================================

return {
    "williamboman/mason.nvim",
    dependencies = {
        "williamboman/mason-lspconfig.nvim",
    },
    event = { "BufReadPost", "BufNewFile" },
    config = function()
        -- mason UI 配置
        require("mason").setup({
            ui = {
                border = "rounded",
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗",
                },
            },
        })

        -- 自动安装 LSP 服务器
        require("mason-lspconfig").setup({
            ensure_installed = {
                "pyright",     -- Python
                "lua_ls",      -- Lua
                "bashls",      -- Bash
                "jsonls",      -- JSON
                "yamlls",      -- YAML
            },
            automatic_installation = true,
        })

        -- 获取补全能力（blink.cmp）
        local capabilities = vim.lsp.protocol.make_client_capabilities()
        local ok, blink = pcall(require, "blink.cmp")
        if ok then
            capabilities = blink.get_lsp_capabilities(capabilities)
        end

        -- =====================================================================
        -- 使用 vim.lsp.config + vim.lsp.enable（Neovim 0.11+ 原生 API）
        -- =====================================================================

        -- Python (pyright)
        vim.lsp.config("pyright", {
            cmd = { "pyright-langserver", "--stdio" },
            filetypes = { "python" },
            root_markers = { "pyproject.toml", "setup.py", "pyrightconfig.json", ".git" },
            capabilities = capabilities,
            settings = {
                python = {
                    analysis = {
                        typeCheckingMode = "basic",
                        autoSearchPaths = true,
                        useLibraryCodeForTypes = true,
                        diagnosticMode = "openFilesOnly",
                    },
                },
            },
        })

        -- Lua (lua_ls)
        vim.lsp.config("lua_ls", {
            cmd = { "lua-language-server" },
            filetypes = { "lua" },
            root_markers = { ".luarc.json", ".luarc.jsonc", ".git" },
            capabilities = capabilities,
            settings = {
                Lua = {
                    runtime = { version = "LuaJIT" },
                    diagnostics = {
                        globals = { "vim" },
                    },
                    workspace = {
                        library = vim.api.nvim_get_runtime_file("", true),
                        checkThirdParty = false,
                    },
                    telemetry = { enable = false },
                },
            },
        })

        -- Bash
        vim.lsp.config("bashls", {
            cmd = { "bash-language-server", "start" },
            filetypes = { "sh", "bash" },
            root_markers = { ".git" },
            capabilities = capabilities,
        })

        -- JSON
        vim.lsp.config("jsonls", {
            cmd = { "vscode-json-language-server", "--stdio" },
            filetypes = { "json", "jsonc" },
            root_markers = { ".git" },
            capabilities = capabilities,
        })

        -- YAML
        vim.lsp.config("yamlls", {
            cmd = { "yaml-language-server", "--stdio" },
            filetypes = { "yaml", "yml" },
            root_markers = { ".git" },
            capabilities = capabilities,
        })

        -- 启用所有已配置的 LSP 服务器
        vim.lsp.enable({ "pyright", "lua_ls", "bashls", "jsonls", "yamlls" })
    end,
}
