return {
    {
        -- FIXME: currently broken
        "smjonas/inc-rename.nvim",
        opts = {
            show_message = true,
        },
        keys = {
            {"<leader>rn", ":IncRename "}
        },
        init = function()
            vim.o.inccommand = "split"
            vim.o.cmdwinheight = 25
        end,
    },
}
