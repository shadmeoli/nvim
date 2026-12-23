-- File: lua/custom/plugins/lualine.lua
return {
  'nvim-lualine/lualine.nvim',
  config = function()
    local lualine = require 'lualine'
    -- Keep in sync with colors/qa-evergreen.lua
    local palette = {
      bg_alt = '#0D1A1B',
      fg = '#F2F5F1',
      sand = '#E5C48D',
      cyan = '#8DC2D0',
      emerald = '#7AD3AA',
      amber = '#E6B87A',
      sage = '#A7D8BD',
      mint_bright = '#8CE0B5',
      sky = '#86B8D4',
      coral = '#E07A75',
    }

    local colors = {
      bg = palette.bg_alt,
      fg = palette.fg,
      yellow = palette.sand,
      cyan = palette.cyan,
      green = palette.emerald,
      orange = palette.amber,
      violet = palette.sage,
      magenta = palette.mint_bright,
      blue = palette.sky,
      red = palette.coral,
    }

    local conditions = {
      buffer_not_empty = function()
        return vim.fn.empty(vim.fn.expand '%:t') ~= 1
      end,
      hide_in_width = function()
        return vim.fn.winwidth(0) > 80
      end,
      check_git_workspace = function()
        local filepath = vim.fn.expand '%:p:h'
        local gitdir = vim.fn.finddir('.git', filepath .. ';')
        return gitdir and #gitdir > 0 and #gitdir < #filepath
      end,
    }

    local config = {
      options = {
        component_separators = '',
        section_separators = '',
        theme = {
          normal = { c = { fg = colors.fg, bg = colors.bg } },
          inactive = { c = { fg = colors.fg, bg = colors.bg } },
        },
      },
      sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_y = {},
        lualine_z = {},
        lualine_c = {},
        lualine_x = {},
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_y = {},
        lualine_z = {},
        lualine_c = {},
        lualine_x = {},
      },
    }

    local function ins_left(component)
      table.insert(config.sections.lualine_c, component)
    end

    local function ins_right(component)
      table.insert(config.sections.lualine_x, component)
    end

    ins_left {
      function()
        return '▊'
      end,
      color = { fg = colors.blue },
      padding = { left = 0, right = 1 },
    }
    ins_left { 'filename', cond = conditions.buffer_not_empty, color = { fg = colors.magenta, gui = 'bold' } }
    ins_left { 'location' }

    ins_right { 'branch', icon = '', color = { fg = colors.violet, gui = 'bold' } }
    ins_right {
      'diff',
      symbols = { added = ' ', modified = '󰝤 ', removed = ' ' },
      diff_color = {
        added = { fg = colors.green },
        modified = { fg = colors.orange },
        removed = { fg = colors.red },
      },
      cond = conditions.hide_in_width,
    }
    ins_right {
      'diagnostics',
      sources = { 'nvim_diagnostic' },
      symbols = { error = ' ', warn = ' ', info = ' ' },
      diagnostics_color = {
        error = { fg = colors.red },
        warn = { fg = colors.yellow },
        info = { fg = colors.cyan },
      },
    }

    ins_right {
      function()
        return '▊'
      end,
      color = { fg = colors.blue },
      padding = { left = 1 },
    }

    lualine.setup(config)
  end,
}
