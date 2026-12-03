-- Wrap comments at 100 columns and continue them on Enter, o and O.
-- Code lines are not wrapped, because formatoptions has no 't'.
vim.opt_local.textwidth = 100
vim.opt_local.formatoptions:append 'ro'

-- Build, run and test the package of the current file, like vim-go did.
-- Build errors go to the quickfix list; close it with <leader>Q.
vim.cmd.compiler 'go'
local function map(lhs, rhs, desc) vim.keymap.set('n', lhs, rhs, { buffer = true, desc = desc }) end
map('<leader>gb', '<cmd>silent make! -o /dev/null %:p:h<CR><cmd>cwindow<CR>', '[G]o [B]uild')
map('<leader>gr', '<cmd>!go run %:p:h<CR>', '[G]o [R]un')
map('<leader>gt', '<cmd>!go test %:p:h<CR>', '[G]o [T]est')
map('<leader>gc', '<cmd>!go test -cover %:p:h<CR>', '[G]o test [C]overage')
