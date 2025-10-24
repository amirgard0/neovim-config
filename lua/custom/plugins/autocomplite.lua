return { -- Autocompletion
  'saghen/blink.cmp',
  event = 'VimEnter',
  version = '1.*',
  dependencies = {
    -- Snippet Engine
    {
      'L3MON4D3/LuaSnip',
      version = '2.*',
      build = (function()
        -- Build Step is needed for regex support in snippets.
        -- This step is not supported in many windows environments.
        -- Remove the below condition to re-enable on windows.
        if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
          return
        end
        return 'make install_jsregexp'
      end)(),
      dependencies = {
        -- `friendly-snippets` contains a variety of premade snippets.
        --    See the README about individual language/framework/plugin snippets:
        --    https://github.com/rafamadriz/friendly-snippets
        {
          'rafamadriz/friendly-snippets',
          config = function()
            require('luasnip.loaders.from_vscode').lazy_load()
          end,
        },
      },
      opts = {},
    },
    'folke/lazydev.nvim',
    {
      'windwp/nvim-autopairs',
      event = 'InsertEnter',
      config = function()
        local npairs = require 'nvim-autopairs'
        npairs.setup {
          check_ts = true, -- use treesitter for better pairing
          fast_wrap = {},
        }

        -- Optional: integrate with Blink for auto-pair confirmation
        local blink_ok, blink = pcall(require, 'blink.cmp')
        if blink_ok then
          ---@diagnostic disable-next-line: inject-field
          blink.confirm = function(...)
            require('nvim-autopairs.completion.cmp').on_confirm_done()(...)
          end
        end
      end,
    },
    {
      'windwp/nvim-ts-autotag',
      event = 'InsertEnter',
      config = function()
        require('nvim-ts-autotag').setup {
          opts = {
            enable_close = true, -- auto close tags
            enable_rename = true, -- auto rename paired tags
            enable_close_on_slash = false,
          },
        }
      end,
    },
  },
  --- @module 'blink.cmp'
  --- @type blink.cmp.Config
  opts = {
    keymap = {
      preset = 'default',
    },

    appearance = {
      nerd_font_variant = 'mono',
    },

    completion = {
      ---- By default, you may press `<c-space>` to show the documentation.
      ---- Optionally, set `auto_show = true` to show the documentation after a delay.
      documentation = { auto_show = false, auto_show_delay_ms = 500 },
    },

    sources = {
      default = { 'lsp', 'snippets', 'lazydev', 'path' },
      providers = {
        lsp = { score_offset = 1000 },
        snippets = { score_offset = 900 },
        lazydev = { module = 'lazydev.integrations.blink', score_offset = 800 },
        path = { score_offset = 50 },
      },
    },

    snippets = { preset = 'luasnip' },

    -- Blink.cmp includes an optional, recommended rust fuzzy matcher,
    -- which automatically downloads a prebuilt binary when enabled.
    --
    -- By default, we use the Lua implementation instead, but you may enable
    -- the rust implementation via `'prefer_rust_with_warning'`
    --
    -- See :h blink-cmp-config-fuzzy for more information
    fuzzy = { implementation = 'prefer_rust_with_warning' },

    -- Shows a signature help window while you type arguments for a function
    signature = { enabled = true },
  },
}
