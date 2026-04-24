-- =====================================================================
-- Git 集成：gitsigns
-- =====================================================================

return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
        signs = {
            add          = { text = "▎" },
            change       = { text = "▎" },
            delete       = { text = "" },
            topdelete    = { text = "" },
            changedelete = { text = "▎" },
            untracked    = { text = "▎" },
        },
        on_attach = function(bufnr)
            local gs = package.loaded.gitsigns
            local map = function(mode, l, r, desc)
                vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
            end

            -- 导航
            map("n", "]h", gs.next_hunk, "Git: 下一个修改块")
            map("n", "[h", gs.prev_hunk, "Git: 上一个修改块")

            -- 操作
            map("n", "<leader>gs", gs.stage_hunk, "Git: 暂存修改块")
            map("n", "<leader>gr", gs.reset_hunk, "Git: 还原修改块")
            map("n", "<leader>gp", gs.preview_hunk, "Git: 预览修改块")
            map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Git: 行 Blame")
            map("n", "<leader>gd", gs.diffthis, "Git: Diff")
        end,
    },
}
