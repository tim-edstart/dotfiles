-- Better Solarized Light for Neovim.
-- Palette and token colours from the VS Code theme (edheltzel/vscode-better-solarized,
-- themes/better-solarized-light.json). Tints such as search and diff backgrounds blend
-- an accent into the background, since Vim highlights have no alpha.

vim.cmd 'highlight clear'
if vim.fn.exists('syntax_on') == 1 then vim.cmd 'syntax reset' end
vim.o.background = 'light'
vim.o.termguicolors = true
vim.g.colors_name = 'better-solarized-light'

local c = {
  bg        = '#FDF6E3',  -- base3
  bg_alt    = '#EEE8D5',  -- base2: popups, sidebars, status bar, current line
  bg_tab    = '#D9D2C2',  -- tab strip
  bg_sel    = '#D3CBB7',  -- inactive tab, selected menu item
  border    = '#DDD6C1',
  fg        = '#657B83',  -- base00
  fg_bright = '#586E75',  -- base01
  fg_dim    = '#93A1A1',  -- base1
  line_nr   = '#B4B8AC',
  comment   = '#93A1A1',
  keyword   = '#6C71C4',  -- violet
  operator  = '#2AA198',  -- cyan: operators and punctuation
  string    = '#859900',  -- green
  number    = '#CB4B16',  -- orange: numbers, constants, parameters
  func      = '#268BD2',  -- blue
  type      = '#B58900',  -- yellow
  tag       = '#CF4B56',
  magenta   = '#D33682',
  accent    = '#D3AF86',
  selection = '#BFC1B6',  -- #00212B at 25%
  search    = '#E7D59F',  -- yellow at 30%
  search_cur= '#EEC3A6',  -- orange at 30%
  red       = '#DC322F',
  yellow    = '#B58900',
  green     = '#859900',
  blue      = '#268BD2',
  diff_add  = '#E5E3B6',  -- green at 20%
  diff_chg  = '#DDE6E0',  -- blue at 15%
  diff_del  = '#F6CFBF',  -- red at 20%
  diff_txt  = '#BCD6DE',  -- blue at 30%
}

local hl = function(group, spec) vim.api.nvim_set_hl(0, group, spec) end
local link = function(group, target) vim.api.nvim_set_hl(0, group, { link = target }) end

-- Editor UI
hl('Normal',        { fg = c.fg, bg = c.bg })
hl('NormalNC',      { fg = c.fg, bg = c.bg })
hl('NormalFloat',   { fg = c.fg, bg = c.bg_alt })
hl('FloatBorder',   { fg = c.fg_dim, bg = c.bg_alt })
hl('FloatTitle',    { fg = c.fg_bright, bg = c.bg_alt, bold = true })
hl('Cursor',        { fg = c.bg, bg = c.fg })
hl('CursorLine',    { bg = c.bg_alt })
hl('CursorColumn',  { bg = c.bg_alt })
hl('ColorColumn',   { bg = c.bg_alt })
hl('CursorLineNr',  { fg = c.fg_bright, bg = c.bg_alt })
hl('LineNr',        { fg = c.line_nr })
hl('SignColumn',    { bg = c.bg })
hl('FoldColumn',    { fg = c.line_nr, bg = c.bg })
hl('Folded',        { fg = c.comment, bg = c.bg_alt })
hl('VertSplit',     { fg = c.border })
hl('WinSeparator',  { fg = c.border })
hl('StatusLine',    { fg = c.fg_bright, bg = c.bg_alt })
hl('StatusLineNC',  { fg = c.fg_dim, bg = c.bg_alt })
hl('TabLine',       { fg = c.fg, bg = c.bg_sel })
hl('TabLineFill',   { bg = c.bg_tab })
hl('TabLineSel',    { fg = c.fg_bright, bg = c.bg, bold = true })
hl('WinBar',        { fg = c.fg, bg = c.bg })
hl('WinBarNC',      { fg = c.fg_dim, bg = c.bg })
hl('Pmenu',         { fg = c.fg, bg = c.bg_alt })
hl('PmenuSel',      { fg = c.fg_bright, bg = c.bg_sel })
hl('PmenuMatch',    { fg = c.func, bold = true })
hl('PmenuSbar',     { bg = c.bg_alt })
hl('PmenuThumb',    { bg = c.bg_sel })
hl('Visual',        { bg = c.selection })
hl('VisualNOS',     { bg = c.selection })
hl('Search',        { bg = c.search })
hl('IncSearch',     { bg = c.search_cur })
hl('CurSearch',     { bg = c.search_cur })
hl('Substitute',    { bg = c.search_cur })
hl('MatchParen',    { fg = c.fg_bright, bg = c.bg_sel, bold = true })
hl('NonText',       { fg = c.line_nr })
hl('Whitespace',    { fg = c.line_nr })
hl('SpecialKey',    { fg = c.line_nr })
hl('EndOfBuffer',   { fg = c.bg })
hl('Directory',     { fg = c.func })
hl('Title',         { fg = c.fg_bright, bold = true })
hl('ErrorMsg',      { fg = c.red })
hl('WarningMsg',    { fg = c.yellow })
hl('MoreMsg',       { fg = c.green })
hl('ModeMsg',       { fg = c.fg })
hl('Question',      { fg = c.green })
hl('QuickFixLine',  { bg = c.bg_alt, bold = true })
hl('SpellBad',      { undercurl = true, sp = c.red })
hl('SpellCap',      { undercurl = true, sp = c.yellow })
hl('SpellRare',     { undercurl = true, sp = c.keyword })
hl('SpellLocal',    { undercurl = true, sp = c.operator })
hl('WildMenu',      { fg = c.fg_bright, bg = c.bg_sel })

-- Diff
hl('DiffAdd',       { bg = c.diff_add })
hl('DiffChange',    { bg = c.diff_chg })
hl('DiffDelete',    { fg = '#D9A99A', bg = c.diff_del })
hl('DiffText',      { bg = c.diff_txt })
hl('Added',         { fg = c.green })
hl('Changed',       { fg = c.yellow })
hl('Removed',       { fg = c.red })

-- Syntax
hl('Comment',       { fg = c.comment, italic = true })
hl('Constant',      { fg = c.number })
hl('String',        { fg = c.string })
hl('Character',     { fg = c.number })
hl('Number',        { fg = c.number })
hl('Float',         { fg = c.number })
hl('Boolean',       { fg = c.number })
hl('Identifier',    { fg = c.fg })
hl('Function',      { fg = c.func })
hl('Statement',     { fg = c.keyword })
hl('Keyword',       { fg = c.keyword })
hl('Conditional',   { fg = c.keyword })
hl('Repeat',        { fg = c.keyword })
hl('Label',         { fg = c.keyword })
hl('Exception',     { fg = c.keyword })
hl('Operator',      { fg = c.operator })
hl('PreProc',       { fg = c.keyword })
hl('Include',       { fg = c.keyword })
hl('Define',        { fg = c.keyword })
hl('Macro',         { fg = c.func })
hl('Type',          { fg = c.type })
hl('StorageClass',  { fg = c.keyword })
hl('Structure',     { fg = c.keyword })
hl('Typedef',       { fg = c.keyword })
hl('Special',       { fg = c.operator })
hl('SpecialChar',   { fg = c.number })
hl('Tag',           { fg = c.tag })
hl('Delimiter',     { fg = c.operator })
hl('SpecialComment',{ fg = c.comment, italic = true })
hl('Debug',         { fg = c.red })
hl('Underlined',    { fg = c.func, underline = true })
hl('Error',         { fg = c.red })
hl('Todo',          { fg = c.magenta, bold = true, italic = true })

-- Treesitter
link('@variable',              'Identifier')
hl('@variable.builtin',        { fg = c.fg, italic = true })
hl('@variable.parameter',      { fg = c.number })
link('@variable.member',       'Identifier')
link('@property',              'Identifier')
link('@constant',              'Constant')
link('@constant.builtin',      'Constant')
link('@constant.macro',        'Macro')
link('@module',                'Type')
link('@label',                 'Label')
link('@string',                'String')
hl('@string.escape',           { fg = c.number })
hl('@string.regexp',           { fg = c.operator })
hl('@string.special',          { fg = c.number })
hl('@string.special.symbol',   { fg = c.string })
link('@character',             'Character')
link('@number',                'Number')
link('@boolean',               'Boolean')
link('@type',                  'Type')
link('@type.builtin',          'Type')
link('@type.definition',       'Type')
hl('@attribute',               { fg = c.func, italic = true })
link('@function',              'Function')
link('@function.call',         'Function')
link('@function.builtin',      'Function')
link('@function.macro',        'Macro')
link('@function.method',       'Function')
link('@function.method.call',  'Function')
link('@constructor',           'Type')
link('@operator',              'Operator')
link('@keyword',               'Keyword')
link('@punctuation',           'Delimiter')
link('@punctuation.special',   'Delimiter')
link('@comment',               'Comment')
link('@comment.documentation', 'Comment')
hl('@comment.todo',            { fg = c.magenta, bold = true, italic = true })
hl('@comment.error',           { fg = c.red, bold = true })
hl('@comment.warning',         { fg = c.yellow, bold = true })
hl('@comment.note',            { fg = c.func, bold = true })
hl('@tag',                     { fg = c.tag })
hl('@tag.attribute',           { fg = c.keyword })
hl('@tag.delimiter',           { fg = c.operator })
hl('@markup.heading',          { fg = c.tag, bold = true })
hl('@markup.strong',           { bold = true })
hl('@markup.italic',           { italic = true })
hl('@markup.strikethrough',    { fg = c.fg_dim, strikethrough = true })
hl('@markup.link',             { fg = c.keyword })
hl('@markup.link.url',         { fg = c.func, underline = true })
hl('@markup.raw',              { fg = c.fg, bg = c.bg_alt })
hl('@markup.list',             { fg = c.func })
hl('@markup.quote',            { fg = c.comment, italic = true })
link('@diff.plus',             'Added')
link('@diff.minus',            'Removed')
link('@diff.delta',            'Changed')

-- LSP semantic tokens
hl('@lsp.type.parameter',      { fg = c.number })
link('@lsp.type.property',     'Identifier')
link('@lsp.type.enumMember',   'Constant')
link('@lsp.type.typeParameter','Type')
hl('@lsp.type.annotation',     { fg = c.func, italic = true })
hl('@lsp.type.decorator',      { fg = c.func, italic = true })
link('@lsp.type.namespace',    'Type')
link('@lsp.type.method',       'Function')
link('@lsp.type.function',     'Function')
link('@lsp.typemod.variable.readonly', 'Identifier')
hl('@lsp.typemod.property.static',     { fg = c.fg, italic = true })
hl('@lsp.typemod.method.static',       { fg = c.func, italic = true })
hl('@lsp.mod.deprecated',      { strikethrough = true })

-- Diagnostics
hl('DiagnosticError',          { fg = c.red })
hl('DiagnosticWarn',           { fg = c.yellow })
hl('DiagnosticInfo',           { fg = c.func })
hl('DiagnosticHint',           { fg = c.fg_dim })
hl('DiagnosticOk',             { fg = c.green })
hl('DiagnosticUnderlineError', { undercurl = true, sp = c.red })
hl('DiagnosticUnderlineWarn',  { undercurl = true, sp = c.yellow })
hl('DiagnosticUnderlineInfo',  { undercurl = true, sp = c.func })
hl('DiagnosticUnderlineHint',  { undercurl = true, sp = c.fg_dim })
hl('DiagnosticUnnecessary',    { fg = c.fg_dim })
hl('LspReferenceText',         { bg = c.bg_tab })
hl('LspReferenceRead',         { bg = c.bg_tab })
hl('LspReferenceWrite',        { bg = c.search })
hl('LspInlayHint',             { fg = c.fg_dim, bg = c.bg_alt })
hl('LspSignatureActiveParameter', { bold = true, underline = true })

-- Git signs
hl('GitSignsAdd',              { fg = c.green })
hl('GitSignsChange',           { fg = c.yellow })
hl('GitSignsDelete',           { fg = c.red })

-- Plugins
link('NeoTreeGitUntracked',    'Changed')
hl('DapCurrentLine',           { bg = c.diff_txt })
hl('RenderMarkdownCode',       { bg = c.bg_alt })
hl('RenderMarkdownCodeBorder', { fg = c.yellow, bg = c.bg_tab, italic = true })

-- Terminal colours (the theme's ANSI palette; it leaves red empty, so Solarized red)
local term = { '#073642', '#DC322F', '#859900', '#B58900', '#268BD2', '#D33682', '#2AA198', '#EEE8D5',
               '#586E75', '#CB4B16', '#586E75', '#657B83', '#839496', '#6C71C4', '#93A1A1', '#EEE8D5' }
for i, col in ipairs(term) do vim.g['terminal_color_' .. (i - 1)] = col end
