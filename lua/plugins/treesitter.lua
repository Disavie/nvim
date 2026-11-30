return {
  'nvim-treesitter/nvim-treesitter',
  dependencies = { 'nvim-lua/plenary.nvim' },
  lazy = false,
  build = ':TSUpdate',

  config = function()
    local ts = require("nvim-treesitter")
    local parsers = { 'odin','cpp', 'python', 'c', 'lua', 'vim', 'vimdoc', 'query', 'markdown'}
    ts.install(parsers)

    vim.api.nvim_create_autocmd('FileType', {
      pattern = { 'odin', 'cpp', 'python', 'c', 'lua', 'vim', 'help', 'query', 'markdown' },
      callback = function()
        vim.treesitter.start()                                    -- highlighting
      end,
    })
  end
}
