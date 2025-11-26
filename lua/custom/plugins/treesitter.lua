return {
  'nvim-treesitter/nvim-treesitter',
  dependencies = {
    'nvim-treesitter/nvim-treesitter-textobjects',
  },
  build = ':TSUpdate',
  main = 'nvim-treesitter.configs',
  opts = {
    ensure_installed = {
      'bash',
      'c',
      'diff',
      'html',
      'lua',
      'luadoc',
      'markdown',
      'markdown_inline',
      'query',
      'vim',
      'vimdoc',
    },

    highlight = { enable = true },
    indent = { enable = true },

    textobjects = {
      select = {
        keymaps = {
          ['at'] = '@function.outer', -- select around tag
          ['it'] = '@function.inner', -- select inside tag
        },
      },
    },
  },
}
