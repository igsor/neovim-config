return {
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-cmdline",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-path",
        },
        opts = function()
            local cmp = require("cmp")
            return {
                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },
                mapping = cmp.mapping.preset.insert({
                    ['<C-j>'] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
                    ['<C-k>'] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert }),
                    ['<C-h>'] = cmp.mapping.scroll_docs(4),
                    ['<C-l>'] = cmp.mapping.scroll_docs(-4),
                    ['<C-p>'] = cmp.mapping.complete(),
                    ['<C-q>'] = cmp.mapping.abort(),
                    -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
                    ['<CR>'] = cmp.mapping.confirm({ select = true }),
                }),
                sources = cmp.config.sources(
                    {{ name = 'nvim_lsp' }},
                    {{ name = 'path' }},
                    {{ name = 'buffer' }}
                    -- {{ name = 'luasnip' }}
                ),
                -- snippet = {
                --     expand = function(args)
                --       require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
                --       -- vim.snippet.expand(args.body) -- For native neovim snippets (Neovim v0.10+)
                --     end,
                -- },
            }
        end,
        config = function(_, opts)
            require('cmp').setup(opts)
            -- register nvim-cmp lsp capabilities
            vim.lsp.config("*", { capabilities = require("cmp_nvim_lsp").default_capabilities() })
            -- ignore agentic buffers
            require('cmp').setup.filetype('AgenticInput', { sources = {} })
        end,
    },
    {
        "hrsh7th/cmp-cmdline",
        config = function(_, opts)
            local cmp = require('cmp')
            -- disable the Wild menu; completions come from cmp.
            vim.opt.wildmenu = false
            -- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
            cmp.setup.cmdline(':', {
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources(
                    {{ name = 'path' }},
                    {{ name = 'cmdline' }}
                ),
                matching = { disallow_symbol_nonprefix_matching = false },
            })
            -- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
            cmp.setup.cmdline({ '/', '?' }, {
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources(
                    {{ name = 'path' }},
                    {{ name = 'buffer' }}
                )
            })
        end,
    },
    {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        config = true,
    },
    {
        "ggml-org/llama.vim",
        opts = {
            -- NOTE: MUST specify all keys!
            api_key = "",
            auto_fim = true,
            enable_at_startup = true,
            endpoint_fim = "http://127.0.0.1:8012/infill",
            endpoint_inst = "http://127.0.0.1:8012/v1/chat/completions",
            fim_debounce_ms = 100,
            info_compact = 3,
            keymap_debug_toggle = "",
            keymap_fim_accept_full = "<C-SPACE>",
            keymap_fim_accept_line = "<C-M-SPACE>",
            keymap_fim_accept_word = "",
            keymap_fim_next = "",
            keymap_fim_prev = "",
            keymap_fim_trigger = "",
            keymap_inst_accept = "<C-SPACE>",
            keymap_inst_cancel = "<Esc>",
            keymap_inst_continue = "",
            keymap_inst_rerun = "",
            keymap_inst_trigger = "",
            max_cache_keys = 250,
            max_line_suffix = 8,
            model_fim = "",
            model_inst = "",
            n_cmpl = 1,
            n_predict = 128,
            n_prefix = 256,
            n_suffix = 64,
            profile = "",
            profiles = {},
            ring_chunk_size = 64,
            ring_n_chunks = 16,
            ring_scope = 1024,
            ring_update_ms = 1000,
            show_info = 0,
            stop_strings_fim = {},
            stop_strings_inst = {},
            t_max_predict_ms = 1000,
            t_max_prompt_ms = 500
        },
        config = function(_, opts)
            vim.g.llama_config = opts
        end,
    },
    -- FIXME: better than ggml-org/llama.vim config-wise but way slower
    -- {
    --   "georg3tom/llama.nvim",
    --   opts = {
    --     auto_fim = true,
    --     -- keymap_trigger = '',
    --     -- stop_strings = { "\n" },
    --     keymap_accept_full = '<C-SPACE>',
    --     keymap_accept_line = '<C-M-SPACE>',
    --   },
    --   config = function(_, opts)
    -- require('llama').setup(opts)
    --   end,
    -- },
}
