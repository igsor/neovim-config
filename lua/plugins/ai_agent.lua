return {
    {
        "carlos-algms/agentic.nvim",
        -- alternatives: "carderne/pi-nvim", "alex35mil/pi.nvim", "pablopunk/pi.nvim", "erkamkavak/pi.nvim", "heavysudo/pi-neovim-plugin", "heavysudo/pi-neovim-plugin",
        opts = {
            -- debug = true, -- log to :messages and ~/.cache/nvim/agentic_debug.log
            provider = "pi-acp",
            acp_providers = {
                ['pi-acp'] = {
                    env = {
                        PI_ACP_PI_COMMAND = os.getenv("HOME") .. "/.config/nvim/plugin-bin/pi/sandkuchen-embedded",
                    }
                },
            },
            slash_commands = { auto_trigger = false }, -- rarely needed for now
            file_picker = { auto_trigger = true },
            diff_preview = {
                enabled = true,
                layout = 'split',
            },
            keymaps = {
                widget = {
                    switch_provider = "<localLeader>p",
                    switch_model = "<localLeader>m",
                    change_thought_level = "<localLeader>t",
                    destroy_session = "<localLeader>D",
                    open_options = "<localLeader>o",
                    select_session = "<localLeader>l"
                },
            },
        },
        keys = function()
            agentic = require('agentic')
            return {
                -- destroy current session
                { "<leader>ai", function() agentic.toggle() end, mode = { "n"}, desc = "Toggle Agentic Chat" },
                { "<leader>aa", function() agentic.add_selection_or_file_to_context() end, mode = { "n", "v" }, desc = "Add file or selection to Agentic to Context" },
                { "<leader>ac", function() agentic.stop_generation() end, desc = "Abort agent", mode = { "n"} },
                { "<localLeader>an", function() agentic.new_session() end, mode = { "n" }, desc = "New Agentic Session" },
                { "<leader>ar", function() agentic.restore_session() end, desc = "Agentic Restore session", silent = true, mode = { "n" } },
                -- { "<leader>ad", function() agentic.add_current_line_diagnostics() end, desc = "Add current line diagnostic to Agentic", mode = { "n" }, },
                -- { "<leader>aD", function() agentic.add_buffer_diagnostics() end, desc = "Add all buffer diagnostics to Agentic", mode = { "n" }, },
            }
        end,
    }

}
