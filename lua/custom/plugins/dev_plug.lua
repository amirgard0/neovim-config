return {
  {
    name = 'dev',
    dir = 'C:/Users/1/AppData/Local/nvim/reloader.nvim/',
    dev = true,
    -- enable = false,
    opts = {
      keymap = {
        reload = {
          { keymap = '<leader>red', plugin_name = 'dev' },
          { keymap = '<leader>req', plugin_name = 'quicklazygit' },
        },
      },
    },
  },
  {
    name = 'quicklazygit',
    dir = 'C:/Users/1/AppData/Local/nvim/quicklazygit.nvim/',
    dev = true,
    opts = {
      keymap = {
        lazygit = '<leader>lag',
      },
    },
  },
}
