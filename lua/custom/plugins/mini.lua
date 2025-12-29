return { -- Collection of various small independent plugins/modules
  'echasnovski/mini.nvim',
  dependencies = { 'nvim-treesitter/nvim-treesitter' },
  config = function()
    -- Better Around/Inside textobjects
    require('mini.ai').setup {
      n_lines = 500,
      search_method = 'cover_or_next',
      -- custom_textobjects = {
      --   -- Override 't' and 'T' textobjects to use Tree-sitter instead of Mini.ai's built-in logic
      --   t = require('mini.ai').gen_spec.treesitter({
      --     a = '@tag.outer', -- for 'at' - around tag
      --     i = '@tag.inner', -- for 'it' - inside tag
      --   }, { use_nvim_treesitter = true, language = { 'tsx', 'typescriptreact' } }),
      --
      --   -- Optionally override 'T' as well if you use it
      --   T = require('mini.ai').gen_spec.treesitter({
      --     a = '@tag.outer', -- for 'aT' - around tag
      --     i = '@tag.inner', -- for 'iT' - inside tag
      --   }, { use_nvim_treesitter = true, language = { 'tsx', 'typescriptreact' } }),
      -- },
    }

    -- Add/delete/replace surroundings (brackets, quotes, etc.)
    require('mini.surround').setup()

    -- Simple and easy statusline
    local statusline = require 'mini.statusline'
    statusline.setup { use_icons = vim.g.have_nerd_font }

    ---@diagnostic disable-next-line: duplicate-set-field
    statusline.section_location = function()
      return '%2l:%-2v'
    end
  end,
}
