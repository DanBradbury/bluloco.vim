vim9script

var config = {
  italics: true,
  terminal: has('gui_running'),
  guicursor: true
}

const colors_dark = {
  bg: '#282c34',
  bg_float: '#21252b',
  bg_highlight: '#2c313a',
  bg_sidebar: '#21252b',
  bg_visual: '#3e4451',
  border: '#181a1f',
  black: '#41505e',
  blue: '#3fc4de',
  cyan: '#10b1fe',
  dark3: '#545862',
  dark5: '#abb2bf',
  fg: '#abb2bf',
  fg_dark: '#798294',
  fg_gutter: '#4b5263',
  git_add: '#8bc34a',
  git_change: '#e5c07b',
  git_delete: '#e06c75',
  green: '#3fc56b',
  magenta: '#ce9cdf',
  orange: '#ff9e64',
  purple: '#ce9cdf',
  red: '#f9867b',
  yellow: '#f9c859'
}

const colors_light = {
  bg: '#f9f9f9',
  bg_float: '#ffffff',
  bg_highlight: '#efefef',
  bg_sidebar: '#ffffff',
  bg_visual: '#d0d0d0',
  border: '#e0e0e0',
  black: '#303030',
  blue: '#275fe4',
  cyan: '#0098dd',
  dark3: '#b0b0b0',
  dark5: '#5a5a5a',
  fg: '#383a42',
  fg_dark: '#696c77',
  fg_gutter: '#d0d0d0',
  git_add: '#22863a',
  git_change: '#c18401',
  git_delete: '#d73a49',
  green: '#10a778',
  magenta: '#823ff1',
  orange: '#c5a332',
  purple: '#823ff1',
  red: '#d52753',
  yellow: '#c5a332'
}

def GetColors(): dict<string>
  if &background == 'light'
    return colors_light
  else
    return colors_dark
  endif
enddef

export def Setup(user_config: dict<any> = {})
  config = extend(config, user_config)
enddef

def Hi(group: string, fg: string = '', bg: string = '', attr: string = '')
  var cmd = 'hi ' .. group

  if !empty(fg)
    cmd ..= ' guifg=' .. fg
  endif

  if !empty(bg)
    cmd ..= ' guibg=' .. bg
  endif

  if !empty(attr)
    cmd ..= ' gui=' .. attr
  endif

  execute cmd
enddef

def Link(from: string, to: string)
  execute 'hi! link ' .. from .. ' ' .. to
enddef

export def Load()
  if exists('syntax_on')
    syntax reset
  endif

  var c = GetColors()
  var italic = config.italics ? 'italic' : 'NONE'

  Hi('Normal', c.fg, c.bg)
  Hi('NormalFloat', c.fg, c.bg_float)
  Hi('NormalNC', c.fg, c.bg)
  Hi('Comment', c.fg_dark, '', italic)
  Hi('Constant', c.cyan)
  Hi('String', c.green)
  Hi('Character', c.green)
  Hi('Number', c.orange)
  Hi('Boolean', c.orange)
  Hi('Float', c.orange)
  Hi('Identifier', c.blue)
  Hi('Function', c.yellow)
  Hi('Statement', c.magenta, '', 'NONE')
  Hi('Conditional', c.magenta, '', italic)
  Hi('Repeat', c.magenta, '', italic)
  Hi('Label', c.magenta)
  Hi('Operator', c.fg)
  Hi('Keyword', c.magenta, '', italic)
  Hi('Exception', c.magenta)
  Hi('PreProc', c.purple)
  Hi('Include', c.purple, '', italic)
  Hi('Define', c.purple)
  Hi('Macro', c.purple)
  Hi('PreCondit', c.purple)
  Hi('Type', c.cyan, '', 'NONE')
  Hi('StorageClass', c.cyan, '', italic)
  Hi('Structure', c.cyan)
  Hi('Typedef', c.cyan)
  Hi('Special', c.blue)
  Hi('SpecialChar', c.orange)
  Hi('Tag', c.blue)
  Hi('Delimiter', c.fg)
  Hi('SpecialComment', c.fg_dark, '', italic)
  Hi('Debug', c.red)
  Hi('Underlined', c.cyan, '', 'underline')
  Hi('Ignore', c.fg_gutter)
  Hi('Error', c.red, c.bg)
  Hi('Todo', c.yellow, c.bg, 'bold')

  Hi('ColorColumn', '', c.bg_visual)
  Hi('Conceal', c.fg_dark)
  Hi('Cursor', c.bg, c.fg)
  Hi('CursorLine', '', c.bg_highlight)
  Hi('CursorColumn', '', c.bg_highlight)
  Hi('CursorLineNr', c.yellow, c.bg_highlight)
  Hi('Directory', c.blue)
  Hi('DiffAdd', c.git_add, c.bg)
  Hi('DiffChange', c.git_change, c.bg)
  Hi('DiffDelete', c.git_delete, c.bg)
  Hi('DiffText', c.blue, c.bg)
  Hi('ErrorMsg', c.red)
  Hi('VertSplit', c.border)
  Hi('Folded', c.fg_dark, c.bg_highlight)
  Hi('FoldColumn', c.fg_gutter, c.bg)
  Hi('SignColumn', c.fg_gutter, c.bg)
  Hi('IncSearch', c.bg, c.yellow)
  Hi('LineNr', c.fg_gutter)
  Hi('MatchParen', c.orange, c.bg_visual, 'bold')
  Hi('ModeMsg', c.fg)
  Hi('MoreMsg', c.green)
  Hi('NonText', c.fg_gutter)
  Hi('Pmenu', c.fg, c.bg_float)
  Hi('PmenuSel', c.bg, c.blue)
  Hi('PmenuSbar', '', c.bg_highlight)
  Hi('PmenuThumb', '', c.fg_gutter)
  Hi('Question', c.green)
  Hi('QuickFixLine', '', c.bg_visual)
  Hi('Search', c.bg, c.yellow)
  Hi('SpecialKey', c.fg_gutter)
  Hi('SpellBad', c.red, '', 'undercurl')
  Hi('SpellCap', c.yellow, '', 'undercurl')
  Hi('SpellLocal', c.blue, '', 'undercurl')
  Hi('SpellRare', c.purple, '', 'undercurl')
  Hi('StatusLine', c.fg, c.bg_highlight)
  Hi('StatusLineNC', c.fg_dark, c.bg_highlight)
  Hi('TabLine', c.fg_dark, c.bg_highlight)
  Hi('TabLineFill', '', c.bg)
  Hi('TabLineSel', c.bg, c.blue)
  Hi('Title', c.blue, '', 'bold')
  Hi('Visual', '', c.bg_visual)
  Hi('VisualNOS', '', c.bg_visual)
  Hi('WarningMsg', c.yellow)
  Hi('Whitespace', c.fg_gutter)
  Hi('WildMenu', c.bg, c.blue)

  Link('TSAnnotation', 'PreProc')
  Link('TSAttribute', 'PreProc')
  Link('TSBoolean', 'Boolean')
  Link('TSCharacter', 'Character')
  Link('TSComment', 'Comment')
  Link('TSConditional', 'Conditional')
  Link('TSConstant', 'Constant')
  Link('TSConstBuiltin', 'Special')
  Link('TSConstMacro', 'Define')
  Link('TSConstructor', 'Function')
  Link('TSException', 'Exception')
  Link('TSField', 'Identifier')
  Link('TSFloat', 'Float')
  Link('TSFunction', 'Function')
  Link('TSFuncBuiltin', 'Special')
  Link('TSFuncMacro', 'Macro')
  Link('TSInclude', 'Include')
  Link('TSKeyword', 'Keyword')
  Link('TSKeywordFunction', 'Keyword')
  Link('TSLabel', 'Label')
  Link('TSMethod', 'Function')
  Link('TSNamespace', 'Identifier')
  Link('TSNumber', 'Number')
  Link('TSOperator', 'Operator')
  Link('TSParameter', 'Identifier')
  Link('TSProperty', 'Identifier')
  Link('TSPunctDelimiter', 'Delimiter')
  Link('TSPunctBracket', 'Delimiter')
  Link('TSPunctSpecial', 'Special')
  Link('TSRepeat', 'Repeat')
  Link('TSString', 'String')
  Link('TSStringRegex', 'String')
  Link('TSStringEscape', 'SpecialChar')
  Link('TSTag', 'Tag')
  Link('TSTagDelimiter', 'Delimiter')
  Link('TSType', 'Type')
  Link('TSTypeBuiltin', 'Type')
  Link('TSVariable', 'Identifier')
  Link('TSVariableBuiltin', 'Special')

  Hi('DiagnosticError', c.red)
  Hi('DiagnosticWarn', c.yellow)
  Hi('DiagnosticInfo', c.blue)
  Hi('DiagnosticHint', c.cyan)
  Hi('DiagnosticUnderlineError', '', '', 'undercurl')
  Hi('DiagnosticUnderlineWarn', '', '', 'undercurl')
  Hi('DiagnosticUnderlineInfo', '', '', 'undercurl')
  Hi('DiagnosticUnderlineHint', '', '', 'undercurl')

  Link('LspReferenceText', 'Visual')
  Link('LspReferenceRead', 'Visual')
  Link('LspReferenceWrite', 'Visual')

  Hi('GitSignsAdd', c.git_add)
  Hi('GitSignsChange', c.git_change)
  Hi('GitSignsDelete', c.git_delete)

  if config.terminal
    if &background == 'dark'
      g:terminal_ansi_colors = [
        c.black, c.red, c.green, c.yellow,
        c.blue, c.magenta, c.cyan, c.fg,
        c.dark3, c.red, c.green, c.yellow,
        c.blue, c.magenta, c.cyan, c.dark5
      ]
    else
      g:terminal_ansi_colors = [
        c.black, c.red, c.green, c.yellow,
        c.blue, c.magenta, c.cyan, c.fg,
        c.dark3, c.red, c.green, c.yellow,
        c.blue, c.magenta, c.cyan, c.dark5
      ]
    endif
  endif

  if config.guicursor
    if &background == 'dark'
      set guicursor=n-v-c:block-Cursor/lCursor
      set guicursor+=i-ci-ve:ver25-Cursor/lCursor
      set guicursor+=r-cr:hor20-Cursor/lCursor
      set guicursor+=o:hor50-Cursor/lCursor
    else
      set guicursor=n-v-c:block-Cursor/lCursor
      set guicursor+=i-ci-ve:ver25-Cursor/lCursor
      set guicursor+=r-cr:hor20-Cursor/lCursor
      set guicursor+=o:hor50-Cursor/lCursor
    endif
  endif
enddef
