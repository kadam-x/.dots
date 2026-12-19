return {
  'romgrk/barbar.nvim',
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
  init = function()
    vim.g.barbar_auto_setup = false
  end,
  opts = {
    animation = false,
    auto_hide = false,
    minimum_padding = 1,
    maximum_padding = 1,
    icons = {
      button = false,
      separator_at_end = false,
    },
  },
  config = function(_, opts)
    require('barbar').setup(opts)

    local map = vim.keymap.set
    local map_opts = { noremap = true, silent = true }

    map('n', '<Tab>', '<Cmd>BufferNext<CR>', map_opts)
    map('n', '<S-Tab>', '<Cmd>BufferPrevious<CR>', map_opts)
  end,
}
