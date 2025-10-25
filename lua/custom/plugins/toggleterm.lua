return {
  'akinsho/toggleterm.nvim',
  version = '*',
  config = function()
    local toggleterm = require 'toggleterm'

    toggleterm.setup {
      size = 20,
      open_mapping = [[<c-\>]],
      hide_numbers = true,
      shade_filetypes = {},
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = true,
      insert_mappings = true,
      persist_size = true,
      direction = 'float',
      close_on_exit = true,
      shell = vim.o.shell,
      float_opts = {
        border = 'curved',
        winblend = 0,
        highlights = {
          border = 'Normal',
          background = 'Normal',
        },
      },
    }

    local Terminal = require('toggleterm.terminal').Terminal
    local map = vim.keymap.set

    -- Terminal 1: Default terminal
    local term1 = Terminal:new {
      direction = 'float',
      on_open = function(term)
        vim.cmd 'startinsert!'
      end,
    }

    -- Terminal 2: Second terminal instance
    local term2 = Terminal:new {
      direction = 'horizontal',
      on_open = function(term)
        vim.cmd 'startinsert!'
      end,
    }

    -- Terminal 3: Vertical terminal
    local term3 = Terminal:new {
      direction = 'vertical',
      size = 60,
      on_open = function(term)
        vim.cmd 'startinsert!'
      end,
    }

    -- Toggle functions for each terminal
    function _TERM1_TOGGLE()
      term1:toggle()
    end

    function _TERM2_TOGGLE()
      term2:toggle()
    end

    function _TERM3_TOGGLE()
      term3:toggle()
    end

    -- Key mappings for multiple terminals
    map('n', '<leader>t1', '<cmd>lua _TERM1_TOGGLE()<CR>', { desc = 'Toggle Terminal 1 (Float)' })
    map('n', '<leader>t2', '<cmd>lua _TERM2_TOGGLE()<CR>', { desc = 'Toggle Terminal 2 (Horizontal)' })
    map('n', '<leader>t3', '<cmd>lua _TERM3_TOGGLE()<CR>', { desc = 'Toggle Terminal 3 (Vertical)' })

    -- Quick access to specific terminals
    map('n', '<leader>tf', '<cmd>lua _TERM1_TOGGLE()<CR>', { desc = 'Toggle Floating Terminal' })
    map('n', '<leader>th', '<cmd>lua _TERM2_TOGGLE()<CR>', { desc = 'Toggle Horizontal Terminal' })
    map('n', '<leader>tv', '<cmd>lua _TERM3_TOGGLE()<CR>', { desc = 'Toggle Vertical Terminal' })

    -- General toggle (uses default)
    map('n', '<leader>tt', '<cmd>ToggleTerm<CR>', { desc = 'Toggle Default Terminal' })
  end,
}
