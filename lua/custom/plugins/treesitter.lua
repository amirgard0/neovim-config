return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    opts = {
      ensure_installed = { 'html', 'css', 'javascript', 'typescript' },

      highlight = { enable = true },
      indent = { enable = true },
    },
  },
}
