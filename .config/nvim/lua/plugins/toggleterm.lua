-- =====================================================================
-- 内置终端：toggleterm
-- =====================================================================

return {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
        { "<C-\\>", "<cmd>ToggleTerm<CR>", desc = "切换终端" },
    },
    opts = {
        size = function(term)
            if term.direction == "horizontal" then
                return 15
            elseif term.direction == "vertical" then
                return vim.o.columns * 0.4
            end
        end,
        open_mapping = [[<C-\>]],
        direction = "float",    -- 浮动终端
        float_opts = {
            border = "rounded",
        },
        shade_terminals = true,
    },
}
