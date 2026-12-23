vim.cmd.highlight 'clear'

if vim.fn.exists 'syntax_on' == 1 then
  vim.cmd.syntax 'reset'
end

vim.g.colors_name = 'qa-evergreen'
vim.o.termguicolors = true
vim.o.background = 'dark'

local transparent = vim.g.qa_evergreen_transparent == true

local p = {
  bg = '#0B1516',
  bg_deep = '#091213',
  bg_alt = '#0D1A1B',
  bg_float = '#112022',
  bg_highlight = '#172B2D',
  bg_visual = '#1E383A',
  bg_search = '#244240',
  border = '#213537',
  border_accent = '#2B4649',

  fg = '#F2F5F1',
  fg_soft = '#DCE6E1',
  fg_dim = '#8FA3A0',
  punct = '#6C8582',
  comment = '#5B7A73',
  gutter = '#4E6865',

  mint = '#84B89D',
  mint_bright = '#8CE0B5',
  emerald = '#7AD3AA',
  sage = '#A7D8BD',
  sand = '#E5C48D',
  amber = '#E6B87A',
  cyan = '#8DC2D0',
  sky = '#86B8D4',
  coral = '#E07A75',

  diff_add_bg = '#0D201B',
  diff_del_bg = '#231113',
  diff_chg_bg = '#101D22',
  diff_txt_bg = '#1C353C',
  diag_err_bg = '#221315',
  diag_warn_bg = '#221D13',
  diag_info_bg = '#112126',
  diag_hint_bg = '#10221E',
}

local bg = transparent and 'NONE' or p.bg
local bg_alt = transparent and 'NONE' or p.bg_alt

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Core UI
hl('Normal', { fg = p.fg, bg = bg })
hl('NormalNC', { fg = p.fg_soft, bg = bg })
hl('NormalFloat', { fg = p.fg, bg = p.bg_float })
hl('FloatBorder', { fg = p.border_accent, bg = p.bg_float })
hl('FloatTitle', { fg = p.mint_bright, bg = p.bg_float, bold = true })
hl('Pmenu', { fg = p.fg_soft, bg = p.bg_float })
hl('PmenuSel', { fg = p.fg, bg = p.bg_highlight, bold = true })
hl('PmenuSbar', { bg = p.bg_alt })
hl('PmenuThumb', { bg = p.border_accent })
hl('PmenuMatch', { fg = p.mint_bright, bold = true })
hl('PmenuMatchSel', { fg = p.mint_bright, bg = p.bg_highlight, bold = true })

hl('Cursor', { fg = p.bg, bg = p.mint })
hl('lCursor', { fg = p.bg, bg = p.mint })
hl('CursorIM', { fg = p.bg, bg = p.mint })
hl('TermCursor', { fg = p.bg, bg = p.mint })
hl('CursorLine', { bg = p.bg_highlight })
hl('CursorColumn', { bg = p.bg_highlight })
hl('CursorLineNr', { fg = p.mint_bright, bg = p.bg_highlight, bold = true })
hl('LineNr', { fg = p.gutter })
hl('LineNrAbove', { fg = p.gutter })
hl('LineNrBelow', { fg = p.gutter })
hl('SignColumn', { fg = p.gutter, bg = bg })
hl('FoldColumn', { fg = p.gutter, bg = bg })
hl('Folded', { fg = p.fg_dim, bg = p.bg_alt, italic = true })
hl('ColorColumn', { bg = p.bg_alt })
hl('Visual', { bg = p.bg_visual })
hl('VisualNOS', { bg = p.bg_visual })
hl('Search', { fg = p.fg, bg = p.bg_search, bold = true })
hl('CurSearch', { fg = p.bg, bg = p.sand, bold = true })
hl('IncSearch', { fg = p.bg, bg = p.sand, bold = true })
hl('Substitute', { fg = p.bg, bg = p.coral, bold = true })
hl('MatchParen', { fg = p.sand, bg = p.bg_visual, bold = true })
hl('NonText', { fg = p.border_accent })
hl('Whitespace', { fg = p.border })
hl('SpecialKey', { fg = p.gutter })
hl('EndOfBuffer', { fg = transparent and p.border or p.bg })
hl('Conceal', { fg = p.comment })
hl('Directory', { fg = p.mint, bold = true })
hl('Title', { fg = p.mint_bright, bold = true })
hl('Question', { fg = p.mint_bright })
hl('MoreMsg', { fg = p.mint })
hl('ModeMsg', { fg = p.fg_soft, bold = true })
hl('WarningMsg', { fg = p.amber, bold = true })
hl('ErrorMsg', { fg = p.coral, bold = true })

hl('WinSeparator', { fg = p.border })
hl('VertSplit', { fg = p.border })
hl('StatusLine', { fg = p.fg, bg = bg_alt })
hl('StatusLineNC', { fg = p.comment, bg = bg_alt })
hl('WinBar', { fg = p.fg_soft, bg = bg })
hl('WinBarNC', { fg = p.comment, bg = bg })
hl('TabLine', { fg = p.fg_dim, bg = p.bg_alt })
hl('TabLineSel', { fg = p.fg, bg = p.bg_highlight, bold = true })
hl('TabLineFill', { bg = p.bg_deep })
hl('QuickFixLine', { bg = p.bg_highlight, bold = true })

-- Standard syntax
hl('Comment', { fg = p.comment, italic = true })
hl('Constant', { fg = p.cyan })
hl('String', { fg = p.sand })
hl('Character', { fg = p.sand })
hl('Number', { fg = p.cyan })
hl('Boolean', { fg = p.cyan, bold = true })
hl('Float', { fg = p.cyan })
hl('Identifier', { fg = p.fg_soft })
hl('Function', { fg = p.mint_bright })
hl('Statement', { fg = p.sage })
hl('Conditional', { fg = p.sage, italic = true })
hl('Repeat', { fg = p.sage, italic = true })
hl('Label', { fg = p.mint })
hl('Operator', { fg = p.punct })
hl('Keyword', { fg = p.sage, italic = true })
hl('Exception', { fg = p.coral })
hl('PreProc', { fg = p.sky })
hl('Include', { fg = p.sage })
hl('Define', { fg = p.sage })
hl('Macro', { fg = p.sky })
hl('PreCondit', { fg = p.sage })
hl('Type', { fg = p.sky })
hl('StorageClass', { fg = p.sage, italic = true })
hl('Structure', { fg = p.sky })
hl('Typedef', { fg = p.sky })
hl('Special', { fg = p.mint })
hl('SpecialChar', { fg = p.amber })
hl('Tag', { fg = p.emerald })
hl('Delimiter', { fg = p.punct })
hl('SpecialComment', { fg = p.fg_dim, italic = true })
hl('Debug', { fg = p.amber })
hl('Underlined', { fg = p.sky, underline = true })
hl('Ignore', { fg = p.gutter })
hl('Error', { fg = p.coral, bg = p.diag_err_bg })
hl('Todo', { fg = p.bg, bg = p.sand, bold = true })

-- Diagnostics
hl('DiagnosticError', { fg = p.coral })
hl('DiagnosticWarn', { fg = p.amber })
hl('DiagnosticInfo', { fg = p.sky })
hl('DiagnosticHint', { fg = p.mint })
hl('DiagnosticOk', { fg = p.mint_bright })
hl('DiagnosticVirtualTextError', { fg = p.coral, bg = p.diag_err_bg })
hl('DiagnosticVirtualTextWarn', { fg = p.amber, bg = p.diag_warn_bg })
hl('DiagnosticVirtualTextInfo', { fg = p.sky, bg = p.diag_info_bg })
hl('DiagnosticVirtualTextHint', { fg = p.mint, bg = p.diag_hint_bg })
hl('DiagnosticUnderlineError', { sp = p.coral, undercurl = true })
hl('DiagnosticUnderlineWarn', { sp = p.amber, undercurl = true })
hl('DiagnosticUnderlineInfo', { sp = p.sky, undercurl = true })
hl('DiagnosticUnderlineHint', { sp = p.mint, undercurl = true })
hl('DiagnosticSignError', { fg = p.coral, bg = bg })
hl('DiagnosticSignWarn', { fg = p.amber, bg = bg })
hl('DiagnosticSignInfo', { fg = p.sky, bg = bg })
hl('DiagnosticSignHint', { fg = p.mint, bg = bg })

-- LSP references & inlays
hl('LspReferenceText', { bg = p.bg_highlight })
hl('LspReferenceRead', { bg = p.bg_highlight })
hl('LspReferenceWrite', { bg = p.bg_visual })
hl('LspSignatureActiveParameter', { fg = p.sand, bg = p.bg_visual, bold = true })
hl('LspInlayHint', { fg = p.gutter, bg = p.bg_alt, italic = true })
hl('LspCodeLens', { fg = p.comment, italic = true })

-- Diff & GitSigns (matched to Band 2 split-diff)
hl('DiffAdd', { fg = p.emerald, bg = p.diff_add_bg })
hl('DiffChange', { fg = p.sky, bg = p.diff_chg_bg })
hl('DiffDelete', { fg = p.coral, bg = p.diff_del_bg })
hl('DiffText', { fg = p.fg, bg = p.diff_txt_bg, bold = true })
hl('Added', { fg = p.emerald })
hl('Changed', { fg = p.sand })
hl('Removed', { fg = p.coral })
hl('GitSignsAdd', { fg = p.emerald, bg = bg })
hl('GitSignsChange', { fg = p.sand, bg = bg })
hl('GitSignsDelete', { fg = p.coral, bg = bg })
hl('GitSignsCurrentLineBlame', { fg = p.gutter, italic = true })

-- Treesitter
hl('@comment', { fg = p.comment, italic = true })
hl('@comment.documentation', { fg = p.fg_dim, italic = true })
hl('@comment.error', { fg = p.bg, bg = p.coral, bold = true })
hl('@comment.warning', { fg = p.bg, bg = p.amber, bold = true })
hl('@comment.todo', { fg = p.bg, bg = p.sand, bold = true })
hl('@comment.note', { fg = p.bg, bg = p.cyan, bold = true })

hl('@variable', { fg = p.fg })
hl('@variable.builtin', { fg = p.cyan, italic = true })
hl('@variable.parameter', { fg = p.fg_soft })
hl('@variable.member', { fg = p.mint })

hl('@constant', { fg = p.cyan })
hl('@constant.builtin', { fg = p.cyan, bold = true })
hl('@constant.macro', { fg = p.sky })

hl('@module', { fg = p.fg_soft })
hl('@label', { fg = p.mint })

hl('@string', { fg = p.sand })
hl('@string.documentation', { fg = p.sand, italic = true })
hl('@string.regexp', { fg = p.amber })
hl('@string.escape', { fg = p.cyan })
hl('@string.special', { fg = p.mint_bright })
hl('@string.special.url', { fg = p.sky, underline = true })
hl('@string.special.path', { fg = p.fg_dim })
hl('@character', { fg = p.sand })

hl('@boolean', { fg = p.cyan, bold = true })
hl('@number', { fg = p.cyan })
hl('@number.float', { fg = p.cyan })

hl('@type', { fg = p.sky })
hl('@type.builtin', { fg = p.cyan })
hl('@type.definition', { fg = p.sky, bold = true })
hl('@attribute', { fg = p.amber })
hl('@property', { fg = p.mint })
hl('@field', { fg = p.mint })

hl('@function', { fg = p.mint_bright })
hl('@function.builtin', { fg = p.mint_bright })
hl('@function.call', { fg = p.mint_bright })
hl('@function.macro', { fg = p.sky })
hl('@function.method', { fg = p.mint_bright })
hl('@function.method.call', { fg = p.mint_bright })
hl('@constructor', { fg = p.sky })

hl('@operator', { fg = p.punct })
hl('@keyword', { fg = p.sage, italic = true })
hl('@keyword.function', { fg = p.sage, italic = true })
hl('@keyword.operator', { fg = p.mint })
hl('@keyword.import', { fg = p.sage })
hl('@keyword.return', { fg = p.sage, italic = true })
hl('@keyword.conditional', { fg = p.sage, italic = true })
hl('@keyword.repeat', { fg = p.sage, italic = true })
hl('@keyword.exception', { fg = p.coral })

hl('@punctuation', { fg = p.punct })
hl('@punctuation.delimiter', { fg = p.punct })
hl('@punctuation.bracket', { fg = p.punct })
hl('@punctuation.special', { fg = p.mint })

hl('@tag', { fg = p.emerald })
hl('@tag.attribute', { fg = p.mint })
hl('@tag.delimiter', { fg = p.punct })

hl('@markup.heading', { fg = p.mint_bright, bold = true })
hl('@markup.strong', { fg = p.fg, bold = true })
hl('@markup.italic', { fg = p.fg_soft, italic = true })
hl('@markup.raw', { fg = p.sand })
hl('@markup.link', { fg = p.sky, underline = true })
hl('@markup.link.label', { fg = p.mint })
hl('@markup.list', { fg = p.mint })

-- YAML / JSON keys match Hero & Diff mocks directly
hl('@property.yaml', { fg = p.mint })
hl('@string.yaml', { fg = p.sand })
hl('@number.yaml', { fg = p.cyan })
hl('@boolean.yaml', { fg = p.cyan, bold = true })
hl('@property.json', { fg = p.mint })

-- LSP Semantic Tokens
hl('@lsp.type.property', { link = '@property' })
hl('@lsp.type.variable', { link = '@variable' })
hl('@lsp.type.parameter', { link = '@variable.parameter' })
hl('@lsp.type.function', { link = '@function' })
hl('@lsp.type.method', { link = '@function.method' })
hl('@lsp.type.type', { link = '@type' })
hl('@lsp.type.interface', { fg = p.sky })
hl('@lsp.type.struct', { fg = p.sky })
hl('@lsp.type.enum', { fg = p.cyan })
hl('@lsp.type.enumMember', { fg = p.sand })
hl('@lsp.type.keyword', { link = '@keyword' })
hl('@lsp.type.namespace', { fg = p.fg_soft })
hl('@lsp.mod.readonly', { fg = p.cyan })

-- Telescope
hl('TelescopeNormal', { fg = p.fg_soft, bg = p.bg_float })
hl('TelescopeBorder', { fg = p.border_accent, bg = p.bg_float })
hl('TelescopeTitle', { fg = p.mint_bright, bg = p.bg_float, bold = true })
hl('TelescopePromptNormal', { fg = p.fg, bg = p.bg_alt })
hl('TelescopePromptBorder', { fg = p.border_accent, bg = p.bg_alt })
hl('TelescopePromptTitle', { fg = p.bg, bg = p.mint, bold = true })
hl('TelescopePromptPrefix', { fg = p.mint_bright, bg = p.bg_alt })
hl('TelescopeSelection', { fg = p.fg, bg = p.bg_highlight, bold = true })
hl('TelescopeSelectionCaret', { fg = p.mint_bright, bg = p.bg_highlight })
hl('TelescopeMatching', { fg = p.sand, bold = true })

-- Neo-tree
hl('NeoTreeNormal', { fg = p.fg_soft, bg = p.bg_deep })
hl('NeoTreeNormalNC', { fg = p.fg_dim, bg = p.bg_deep })
hl('NeoTreeEndOfBuffer', { fg = p.bg_deep, bg = p.bg_deep })
hl('NeoTreeWinSeparator', { fg = p.border, bg = p.bg_deep })
hl('NeoTreeDirectoryName', { fg = p.fg_soft })
hl('NeoTreeDirectoryIcon', { fg = p.mint })
hl('NeoTreeRootName', { fg = p.mint_bright, bold = true })
hl('NeoTreeGitAdded', { fg = p.emerald })
hl('NeoTreeGitModified', { fg = p.sand })
hl('NeoTreeGitDeleted', { fg = p.coral })
hl('NeoTreeGitUntracked', { fg = p.cyan })
hl('NeoTreeIndentMarker', { fg = p.border })

-- Indent Blankline
hl('IblIndent', { fg = p.border })
hl('IblScope', { fg = p.border_accent })

-- WhichKey
hl('WhichKey', { fg = p.mint_bright, bold = true })
hl('WhichKeyGroup', { fg = p.sand })
hl('WhichKeyDesc', { fg = p.fg_soft })
hl('WhichKeySeparator', { fg = p.gutter })
hl('WhichKeyFloat', { bg = p.bg_float })
hl('WhichKeyBorder', { fg = p.border_accent, bg = p.bg_float })

-- Blink / nvim-cmp completion
hl('CmpItemAbbr', { fg = p.fg_soft })
hl('CmpItemAbbrDeprecated', { fg = p.gutter, strikethrough = true })
hl('CmpItemAbbrMatch', { fg = p.mint_bright, bold = true })
hl('CmpItemAbbrMatchFuzzy', { fg = p.sand, bold = true })
hl('CmpItemKindFunction', { fg = p.mint_bright })
hl('CmpItemKindMethod', { fg = p.mint_bright })
hl('CmpItemKindVariable', { fg = p.fg })
hl('CmpItemKindProperty', { fg = p.mint })
hl('CmpItemKindField', { fg = p.mint })
hl('CmpItemKindKeyword', { fg = p.sage })
hl('CmpItemKindClass', { fg = p.sky })
hl('CmpItemKindInterface', { fg = p.sky })
hl('CmpItemKindConstant', { fg = p.cyan })
hl('CmpItemKindSnippet', { fg = p.sand })
hl('BlinkCmpMenu', { fg = p.fg_soft, bg = p.bg_float })
hl('BlinkCmpMenuBorder', { fg = p.border_accent, bg = p.bg_float })
hl('BlinkCmpMenuSelection', { fg = p.fg, bg = p.bg_highlight, bold = true })
hl('BlinkCmpLabelMatch', { fg = p.mint_bright, bold = true })

-- Noice / Notify
hl('NoiceCmdlinePopup', { fg = p.fg, bg = p.bg_float })
hl('NoiceCmdlinePopupBorder', { fg = p.mint, bg = p.bg_float })
hl('NoiceCmdlineIcon', { fg = p.mint_bright })

-- Terminal 16 ANSI colors
vim.g.terminal_color_0 = p.bg_alt
vim.g.terminal_color_1 = p.coral
vim.g.terminal_color_2 = p.mint
vim.g.terminal_color_3 = p.sand
vim.g.terminal_color_4 = p.sky
vim.g.terminal_color_5 = p.sage
vim.g.terminal_color_6 = p.cyan
vim.g.terminal_color_7 = p.fg_soft
vim.g.terminal_color_8 = p.gutter
vim.g.terminal_color_9 = p.coral
vim.g.terminal_color_10 = p.mint_bright
vim.g.terminal_color_11 = p.amber
vim.g.terminal_color_12 = p.sky
vim.g.terminal_color_13 = p.emerald
vim.g.terminal_color_14 = p.cyan
vim.g.terminal_color_15 = p.fg

return p
