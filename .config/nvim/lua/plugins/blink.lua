-- =====================================================================
-- 自动补全：blink.cmp
-- =====================================================================

return {
    "saghen/blink.cmp",
    version = "*",
    dependencies = {
        "L3MON4D3/LuaSnip",
        "rafamadriz/friendly-snippets",
    },
    event = { "InsertEnter", "CmdlineEnter" },
    config = function()
        -- 加载 VSCode 风格代码片段
        require("luasnip.loaders.from_vscode").lazy_load()

        require("blink.cmp").setup({
            keymap = {
                preset = "default",
                ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
                ["<CR>"]      = { "accept", "fallback" },
                ["<Tab>"]     = { "snippet_forward", "select_next", "fallback" },
                ["<S-Tab>"]   = { "snippet_backward", "select_prev", "fallback" },
                ["<C-j>"]     = { "select_next", "fallback" },
                ["<C-k>"]     = { "select_prev", "fallback" },
                ["<C-d>"]     = { "scroll_documentation_down", "fallback" },
                ["<C-u>"]     = { "scroll_documentation_up", "fallback" },
                ["<Esc>"]     = { "cancel", "fallback" },
            },

            sources = {
                default = { "lsp", "snippets", "buffer", "path" },
            },

            completion = {
                list = {
                    max_items = 20,
                },
                menu = {
                    border = "rounded",
                    draw = {
                        columns = {
                            { "kind_icon" },
                            { "label", "label_description", gap = 1 },
                            { "source_name" },
                        },
                    },
                },
                documentation = {
                    auto_show = true,
                    auto_show_delay_ms = 200,
                    window = {
                        border = "rounded",
                    },
                },
            },

            snippets = {
                preset = "luasnip",
            },

            signature = {
                enabled = true,
                window = {
                    border = "rounded",
                },
            },
        })
    end,
}
