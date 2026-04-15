return {
  {
    spec = {
      source = 'chomosuke/typst-preview.nvim',
      opts = {},
      checkout = 'v1.3.2',
    },
    opts = {},
    config = function(opts) require('typst-preview').setup(opts) end,
  },
  {
    spec = { source = 'HakonHarnes/img-clip.nvim' },
    opts = {},
    config = function(opts) require('img-clip').setup(opts) end,
  },
  {
    opts = {},
    config = function(opts) require('mini.statusline').setup(opts) end,
  },
  {
    spec = {
      source = 'javiorfo/nvim-soil',
      depends = { 'javiorfo/nvim-nyctophilia' },
    },
    opts = {},
  },
  -- {
  --   spec = {
  --     source = 'NStefan002/screenkey.nvim',
  --     load_later = false,
  --   },
  --   opts = {},
  --   config = function(opts)
  --     require('screenkey').setup(opts)
  --     vim.cmd([[Screenkey]])
  --   end,
  -- },
  {
    spec = {
      source = 'lewis6991/gitsigns.nvim',
    },
    opts = {},
  },
}
