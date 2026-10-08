return {
    {
        -- FIXME: currently broken
        "smjonas/inc-rename.nvim",
        lazy = false,
        opts = {
            show_message = true,
        },
        keys = {
            {"<leader>rn", ":IncRename "}
        },
        -- FIXME: interferes with substitute. Must change inccommand only for IncRename.
        -- init = function()
        --     vim.opt.inccommand = "split"
        --     vim.opt.cmdwinheight = 25
        -- end,
    },
}
