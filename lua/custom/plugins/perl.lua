-- Perl: perlnavigator runs Perl, perlcritic and perltidy through the
-- ddg-perl container, so it sees the DDG dependencies.
-- Start nvim from the repo root so $workspaceFolder is /usr/local/ddg.
vim.lsp.config('perlnavigator', {
  settings = {
    perlnavigator = {
      perlPath = 'ddg-perl',
      includePaths = { '$workspaceFolder/lib' },
      perltidyProfile = '$workspaceFolder/.perltidyrc',
      perlcriticProfile = '$workspaceFolder/.perlcriticrc',
      perlcriticEnabled = true,
      enableWarnings = true,
    },
  },
})
vim.lsp.enable 'perlnavigator'

vim.keymap.set('n', '<leader>pt', '<cmd>split | terminal ddg-exec prove -lv %<CR>', { desc = '[P]erl [T]est file' })
vim.keymap.set('n', '<leader>pc', '<cmd>!ddg-perl -Ilib -c %<CR>', { desc = '[P]erl [C]ompile check' })

require('which-key').add { { '<leader>p', group = '[P]erl' } }
