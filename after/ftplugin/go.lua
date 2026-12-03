-- Wrap comments at 100 columns and continue them on Enter, o and O.
-- Code lines are not wrapped, because formatoptions has no 't'.
vim.opt_local.textwidth = 100
vim.opt_local.formatoptions:append 'ro'
