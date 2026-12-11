return {
  dir = vim.fn.stdpath 'config',
  name = 'qa-evergreen-local',
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme 'qa-evergreen'
  end,
}
