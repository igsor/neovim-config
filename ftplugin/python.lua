
vim.keymap.set('n', '<leader>f', function()
    vim.lsp.buf.format { async = true }
    vim.lsp.buf.code_action {
        context = { only = { 'source.organizeImports' } },
        apply = true,
    }
    end,
    { buf = 0 }
)
