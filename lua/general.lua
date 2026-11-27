
-- set leader for extra key combinations
-- NOTE: must be set before loading lazy
vim.g.mapleader = ","
vim.g.maplocalleader = ";"

-- use system clipboard
-- NOTE: requires xclip (X11), wl-copy (wayland), or simialr. see :help clipboard
vim.opt.clipboard = 'unnamedplus'

-- allow the mouse to be used in nvim
vim.opt.mouse = 'a'

-- Disable noise
vim.opt.errorbells = false
vim.opt.visualbell = false

-- don't redraw while executing macros (good performance config)
--vim.opt.lazyredraw = true

-- time for mapped sequence to complete [ms]
vim.opt.tm = 500

-- history
vim.opt.history = 1000

-- height of the command bar
vim.opt.cmdheight = 1
