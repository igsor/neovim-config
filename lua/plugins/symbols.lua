return {
    {
        "liuchengxu/vista.vim",
        -- NOTE: could switch to stevearc/aerial.nvim
        -- vista shows signature and better icons.
        init = function()
            vim.keymap.set("n", "<M-s>", "<CMD>Vista!!<CR>")
        end,
    },
}
