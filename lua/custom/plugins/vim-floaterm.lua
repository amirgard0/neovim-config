return {
  'voldikss/vim-floaterm',
  config = function()
    vim.g.floaterm_width = 0.8
    vim.g.floaterm_height = 0.5
    vim.g.floaterm_wintype = 'split' -- floating window (Neovim)
    vim.g.floaterm_position = 'bottom' -- or "center", etc.
    vim.g.floaterm_autoinsert = true
    vim.g.floaterm_autohide = 2 -- hide previous terminals when opening new
    -- Optionally set a nice title format:
    vim.g.floaterm_title = 'Term: $1/$2'

    -- Keymaps
    local map = vim.api.nvim_set_keymap
    local opts = { noremap = true, silent = true }

    -- Toggle default (for current terminal)
    map('n', '<leader>tt', ':FloatermToggle<CR>', opts)
    map('t', '<leader>tt', '<C-\\><C-n>:FloatermToggle<CR>', opts)

    -- Specific terminals (by name)
    -- For terminal 1:
    map('n', '<leader>t1', ':FloatermToggle term1<CR>', opts)
    map('t', '<leader>t1', '<C-\\><C-n>:FloatermToggle term1<CR>', opts)
    -- For terminal 2:
    map('n', '<leader>t2', ':FloatermToggle term2<CR>', opts)
    map('t', '<leader>t2', '<C-\\><C-n>:FloatermToggle term2<CR>', opts)
    -- And so on for t3, t4…

    -- Pre-create named terminals so that the keymaps refer to existing ones:
    vim.cmd [[command! Term1 FloatermNew --name=term1 --height=0.5 --width=0.8]]
    vim.cmd [[command! Term2 FloatermNew --name=term2 --height=0.5 --width=0.8]]
    -- You could also open them with commands like Term1, Term2
  end,
}
