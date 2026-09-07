local hsluv = require("groofbox.hsluv").hsluv_to_hex
local p = require "groofbox.palette"

return {
  -- Primay Text/Cursor --
  Normal                      = { fg = p.gray16, bg  = p.gray1 },
  NormalNC                    = "Normal",
  MatchParen                  = { bg = p.gray4, bold = true },
  Cursor                      = { fg = p.gray14, bg = p.gray0, reverse = true },
  lCursor                     = "Cursor",
  iCursor                     = "Cursor",
  CursorIM                    = "Cursor",
  CursorLine                  = { bg = p.gray2 },
  CursorColumn                = "CursorLine",
  ColorColumn                 = { bg = p.gray2 },

  -- Selection/Search --
  Visual                      = { bg = p.gray3 },
  VisualNOS                   = "Visual",
  Search                      = { fg = p.hl_yellow, bg = p.gray0, reverse = true },
  IncSearch                   = { fg = p.hl_orange, bg = p.gray0, reverse = true },
  Substitute                  = "Search",
  CurSearch                   = "IncSearch",
  QuickFixLine                = "Visual",
  qfLineNr                    = { fg = p.gray16 },

  -- Gutter --
  CursorLineNr                = { fg = p.gray10 },
  Folded                      = { fg = p.gray12, bg = p.gray2 },
  FoldColumn                  = { fg = p.gray12 },
  SignColumn                  = { fg = p.gray16 },
  CursorLineSign              = "SignColumn",
  CursorLineFold              = "FoldColumn",
  LineNr                      = { fg = p.gray5 },
  LineNrAbove                 = "LineNr",
  LineNrBelow                 = "LineNr",
  EndOfBuffer                 = { fg = p.gray5 },

  -- UI --
  VertSplit                   = { fg = p.gray4 },
  WinSeparator                = "VertSplit",
  TabLineSel                  = { fg = p.gray0, bg  = p.gray8 },
  TabLineFill                 = { fg = p.gray11, bg = p.gray1 },
  TabLine                     = { fg = p.gray11, bg = p.gray3 },
  StatusLine                  = { fg = p.gray11, bg = p.gray2 },
  StatusLineNC                = { fg = p.gray10, bg = p.gray2 },
  MsgSeparator                = "StatusLine",
  Pmenu                       = { fg = p.gray16, bg = p.gray3 },
  PmenuSel                    = { fg = p.gray17, bg = p.gray4, bold = true },
  PmenuSbar                   = { bg = p.gray3 },
  PmenuThumb                  = { bg = p.gray8 },
  WildMenu                    = "PmenuSel",
  ToolbarLine                 = { fg = p.gray16, bg = p.gray3 },
  ToolbarButton               = { fg = p.gray17, bg = p.gray3 },
  WinBar                      = "StatusLine",
  WinBarNC                    = "StatusLineNC",

  -- Prompt/Status --
  MsgArea                     = { fg = p.gray16 },
  ModeMsg                     = { fg = p.gray14 },
  Question                    = { fg = p.yellow, bold = true },
  MoreMsg                     = { fg = p.yellow, bold = true },
  WarningMsg                  = { fg = p.yellow, bold = true },
  ErrorMsg                    = { fg = p.red, bold = true },
  Title                       = { fg = p.yellow, bold = true },

  -- Hidden/Non-Printable --
  NonText                     = { fg = p.gray5 },
  Conceal                     = { fg = p.gray8 },
  SpecialKey                  = { fg = p.gray5 },
  Whitespace                  = { fg = p.gray8 },

  -- Diff --
  DiffAdd                     = { bg = p.bg_green },
  DiffChange                  = { bg = p.bg_blue },
  DiffDelete                  = { bg = p.bg_red },
  DiffText                    = { fg = p.gray0, bg = hsluv{60, 95, 70} },

  -- Terminal --
  Terminal                    = "Normal",
  TermCursor                  = { reverse = true },
  StatusLineTerm              = "StatusLine",
  StatusLineTermNC            = "StatusLineNC",

  -- Spelling --
  SpellBad                    = { sp = p.red, undercurl = true },
  SpellCap                    = { sp = p.yellow, undercurl = true },
  SpellRare                   = { sp = p.green, undercurl = true },
  SpellLocal                  = { sp = p.blue, undercurl = true },

  -- Misc --
  Directory  = { fg = p.blue },

  -- Neovim Floats --
  NormalFloat                 = { bg = p.gray2 },
  FloatBorder                 = { fg = p.gray14, bg = p.gray2 },
  FloatTitle                  = { fg = p.gray16, bg = p.gray2 },
  FloatFooter                 = "FloatBorder",

  -- Base syntax highlight groups listed in :help group-name

  Comment                     = { fg=p.gray12, italic = true },
  SpecialComment              = { fg=p.gray16, italic = true },
  Todo                        = { fg=p.gray16, italic = true },

  Constant                    = { fg = p.aqua },
  String                      = { fg = p.green },
  Character                   = { fg = p.aqua },
  Number                      = { fg = p.purple },
  Float                       = "Number",
  Boolean                     = { fg = p.purple },

  Identifier                  = { fg = p.blue },
  Function                    = { fg = p.yellow },

  Statement                   = { fg = p.yellow },
  -- Conditional
  -- Repeat
  -- Label
  Operator                    = { fg= p.gray16 },
  -- Keyword
  -- Exception

  PreProc                     = { fg = p.purple },
  -- Include
  -- Define
  -- Macro
  -- PreCondit

  Type                        = { fg = p.yellow },
  -- StorageClass
  -- Structure
  -- Typedef

  Special                     = { fg = p.yellow },
  -- SpecialChar
  -- Tag
  Delimiter                   = { fg = p.gray16 },
  -- Debug

  Underlined                  = { underline = true },
  Ignore                      = { fg = p.red },
  Error                       = { fg = p.gray0, bg = p.hl_red },

  Underline                   = { underline = true },
  Bold                        = { bold = true },


  --
  -- Treesitter (:h treesitter-highlight-groups)
  --

  ["@variable"]                         = { fg = p.blue },
  ["@variable.builtin"]                 = { fg = p.gray16 },
  ["@variable.parameter"]               = { fg = p.purple },
  ["@variable.parameter.builtin"]       = { fg = p.gray16 },
  ["@variable.member"]                  = { fg = p.green },

  ["@constant"]                         = "@variable",
  ["@constant.builtin"]                 = { fg = p.gray16 },
  ["@constant.macro"]                   = { fg = p.red },

  ["@module"]                           = { fg = p.gray16 },
  ["@module.builtin"]                   = { fg = p.gray16 },
  ["@label"]                            = { fg = p.orange },

  ["@string"]                           = "String",
  ["@string.documentation"]             = { fg = p.gray12 },
  ["@string.regexp"]                    = "String",
  ["@string.escape"]                    = "Special",
  ["@string.special"]                   = "Special",
  ["@string.special.symbol"]            = { fg = p.gray16 },
  ["@string.special.path"]              = { fg = p.gray16 },
  ["@string.special.url"]               = { fg = p.blue },

  ["@character"]                        = "String",
  ["@character.special"]                = "Special",
  ["@character.printf"]                 = "Special",

  ["@boolean"]                          = { fg = p.gray16 },
  ["@number"]                           = { fg = p.gray16 },
  ["@number.float"]                     = { fg = p.gray16 },

  ["@type"]                             = { fg = p.aqua },
  ["@type.builtin"]                     = { fg = p.gray16 },
  ["@type.definition"]                  = { fg = p.gray16 },

  ["@attribute"]                        = { fg = p.gray16 },
  ["@property"]                         = { fg = p.green },

  ["@function"]                         = "Function",
  ["@function.builtin"]                 = "Function",
  ["@function.call"]                    = "Function",
  ["@function.macro"]                   = { fg = p.green, bold = true },

  ["@function.method"]                  = { fg = p.green },
  ["@function.method.call"]             = { fg = p.green },

  ["@constructor"]                      = { fg = p.aqua },
  ["@operator"]                         = { fg = p.gray16 },

  ["@keyword"]                          = { fg = p.gray16 },
  ["@keyword.coroutine"]                = { fg = p.yellow },
  ["@keyword.function"]                 = { fg = p.gray16 },
  ["@keyword.operator"]                 = { fg = p.gray14, bold = true },
  ["@keyword.import"]                   = { fg = p.gray14 },
  ["@keyword.type"]                     = { fg = p.gray16 },
  ["@keyword.modifier"]                 = { fg = p.gray16 },
  ["@keyword.repeat"]                   = { fg = p.gray16 },
  ["@keyword.return"]                   = { fg = p.gray16 },
  ["@keyword.debug"]                    = { fg = p.gray16 },
  ["@keyword.exception"]                = { fg = p.gray14, bold = true },

  ["@keyword.conditional"]              = { fg = p.gray14, bold = true },
  ["@keyword.conditional.ternary"]      = { fg = p.gray16 },

  ["@keyword.directive"]                = { fg = p.gray16 },
  ["@keyword.directive.define"]         = { fg = p.gray16 },

  ["@punctuation.delimiter"]            = { fg = p.gray16 },
  ["@punctuation.bracket"]              = { fg = p.gray16 },
  ["@punctuation.special"]              = { fg = p.gray16 },

  ["@comment"]                          = "Comment",
  ["@comment.documentation"]            = "Comment",

  ["@comment.error"]                    = { fg = p.gray16 },
  ["@comment.warning"]                  = { fg = p.gray16 },
  ["@comment.todo"]                     = { fg = p.gray16 },
  ["@comment.note"]                     = { fg = p.gray16 },

  ["@string.special.url.comment"]       = "Comment",

  ["@markup.strong"]                    = { bold = true },
  ["@markup.italic"]                    = { italic = true },
  ["@markup.strikethrough"]             = { strikethrough = true },
  ["@markup.underline"]                 = { underline = true },

  ["@markup.heading"]                   = { bold = true },

  ["@markup.quote"]                     = { italic = true },
  ["@markup.math"]                      = { fg = p.aqua },
  ["@markup.environment"]               = { fg = p.gray16 },

  ["@markup.link"]                      = { fg = p.blue },
  ["@markup.link.label"]                = { fg = p.orange },
  ["@markup.link.url"]                  = { fg = p.blue, underline = true },

  ["@markup.raw"]                       = { fg = p.green },
  ["@markup.raw.block"]                 = { fg = p.green },

  ["@markup.list"]                      = { fg = p.gray16 },
  ["@markup.list.checked"]              = { fg = p.yellow },
  ["@markup.list.unchecked"]            = { fg = p.yellow },

  ["@diff.plus"]                        = { fg = p.green },
  ["@diff.minus"]                       = { fg = p.red },
  ["@diff.delta"]                       = { fg = p.blue },

  ["@tag"]                              = { fg = p.yellow },
  ["@tag.attribute"]                    = { fg = p.yellow },
  ["@tag.delimiter"]                    = { fg = p.yellow },

  --
  -- Diagnostics (:h diagnostic-highlights)
  --

  DiagnosticError                       = { fg = p.red },
  DiagnosticWarn                        = { fg = p.yellow },
  DiagnosticInfo                        = { fg = p.aqua },
  DiagnosticHint                        = { fg = p.aqua },
  DiagnosticOK                          = { fg = p.green },
  DiagnosticVirtualTextError            = { fg = p.gray10 },
  DiagnosticVirtualTextWarn             = { fg = p.gray10 },
  DiagnosticVirtualTextInfo             = { fg = p.gray10 },
  DiagnosticVirtualTextHint             = { fg = p.gray10 },
  DiagnosticUnderlineError              = { sp = p.red, undercurl = true },
  DiagnosticUnderlineWarn               = { sp = p.yellow, undercurl = true },
  DiagnosticUnderlineInfo               = { sp = p.green, undercurl = true },
  DiagnosticUnderlineHint               = { sp = p.green, undercurl = true },
  DiagnosticFloatingError               = { fg = p.gray16 },
  DiagnosticFloatingWarn                = { fg = p.gray16 },
  DiagnosticFloatingInfo                = { fg = p.gray16 },
  DiagnosticFloatingHint                = { fg = p.gray16 },
  DiagnosticSignError                   = { fg = p.red },
  DiagnosticSignWarn                    = { fg = p.yellow },
  DiagnosticSignInfo                    = { fg = p.blue },
  DiagnosticSignHint                    = { fg = p.aqua },
  DiagnosticDeprecated                  = { sp = p.yellow, undercurl = true },
  DiagnosticUnnecessary                 = { fg = p.gray12 },

  --
  -- Lsp (:h lsp-highlight) and diagnostics (:h diagnostic-highlights)
  --

  -- LspReferenceText                      = { },
  -- LspReferenceRead                      = { },
  -- LspReferenceWrite                     = { },
  LspInlayHint                          = { fg = p.gray10 },
  LspCodeLens                           = { fg = p.gray10},
  LspCodeLensSeparator                  = { fg = p.gray10},
  -- LspSignatureActiveParameter           = { },

  --
  -- Semantic Highlighting
  --

  ["@lsp.type.class"]                   = { fg = p.aqua },
  ["@lsp.type.comment"]                 = {},
  ["@lsp.type.function"]                = { fg = p.yellow },
  ["@lsp.type.macro"]                   = { fg = p.red },
  ["@lsp.type.method"]                  = { fg = p.green },
  ["@lsp.type.namespace"]               = { fg = p.gray16 },
  ["@lsp.type.parameter"]               = { fg = p.purple },
  ["@lsp.type.property"]                = { fg = p.green },
  ["@lsp.type.type"]                    = { fg = p.aqua },
  ["@lsp.type.typeParameter"]           = { fg = p.aqua },
  ["@lsp.type.variable"]                = { fg = p.blue },
  ["@lsp.typemod.variable.defaultLibrary"] = { fg = p.gray16 },
  ["@lsp.mod.documentation"]            = { fg = p.gray12 },

  --
  -- Filetypes
  --

  -- cpp --
  ["@keyword.conditional.cpp"]          = { fg = p.gray16 },
  ["@keyword.exception.cpp"]            = { fg = p.gray16 },
  ["@function.cpp"]                     = { fg = p.gray16 },
  ["@function.builtin.cpp"]             = { fg = p.gray16 },
  ["@function.macro.cpp"]               = { fg = p.gray16 },
  ["@constant.macro.cpp"]               = { fg = p.gray16 },

  -- clangd doesn't identify comments, but if the client doesn't support the
  -- `textDocument/inactiveRegions` extension, clangd will identify
  -- unreachable code with `comment` semantic highlighting.
  ["@lsp.type.comment.cpp"]                 = "DiagnosticUnnecessary",
  ["@lsp.type.type.cpp"]                    = { fg = p.gray16 },
  ["@lsp.type.enum.cpp"]                    = { fg = p.aqua },
  ["@lsp.type.enumMember.cpp"]              = { fg = p.orange },
  ["@lsp.typemod.function.classScope.cpp"]  = { fg = p.orange },
  ["@lsp.typemod.variable.classScope.cpp"]  = { fg = p.orange },
  ["@lsp.typemod.variable.fileScope.cpp"]   = { fg = p.orange },
  ["@lsp.typemod.variable.globalScope.cpp"] = { fg = p.red },

  -- vimdoc --
  ["@label.vimdoc"]                     = { fg = p.gray12, nocombine = true },
  ["@string.special.vimdoc"]            = { fg = p.blue },
  ["@markup.heading.4.vimdoc"]          = { bold = true },

  -- checkhealth --
  -- still uses the old vimdoc/help syntax
  helpCommand                           = { fg = p.green },
  helpHeader                            = { fg = p.gray16 },
  helpSectionDelim                      = { bold = true },
  healthHeadingChar                     = { fg = p.gray4 },

  -- diff --
  diffAdded                             = { fg = p.green },
  diffRemoved                           = { fg = p.red },
  diffChanged                           = { fg = p.blue },
  diffOldFile                           = { fg = p.yellow },
  diffNewFile                           = { fg = p.orange },
  diffFile                              = { fg = p.aqua },
  diffLine                              = { fg = p.gray10 },
  diffSubname                           = { fg = p.gray10 },
  diffIndexLine                         = { fg = p.purple },

  -- gitcommit --
  ["@text.reference.gitcommit"]         = { fg = p.blue, bold = true },
  ["@text.uri.gitcommit"]               = { fg = p.gray16 },
  ["@keyword.gitcommit"]                = { fg = p.green },

  -- csv --
  csvCol0                               = { fg = hsluv{350, 80, 70} },
  csvCol1                               = { fg = hsluv{135, 80, 80} },
  csvCol2                               = { fg = hsluv{15, 90, 60} },
  csvCol3                               = { fg = hsluv{175, 70, 75} },
  csvCol4                               = { fg = hsluv{35, 90, 70} },
  csvCol5                               = { fg = hsluv{225, 70, 75} },
  csvCol6                               = { fg = hsluv{60, 90, 80} },
  csvCol7                               = { fg = hsluv{275, 70, 75} },
  csvCol8                               = { fg = hsluv{100, 90, 80} },

  -- toml --
  ["@property.toml"]                    = { fg = p.blue },

  -- yaml --
  ["@property.yaml"]                    = { fg = p.blue },

  -- markdown --
  -- highlight applied by my custom captures
  ["@markup.table.delimiter"]           = { fg = p.gray11 },
  ["@markup.table.header"]              = { fg = p.gray16, bold = true },

  --
  -- Plugins
  --

  -- Blink --
  BlinkCmpMenuSelection                 = { bg = p.gray4, bold=true },
  BlinkCmpLabelDescription              = { fg = p.gray10 },
  BlinkCmpKind                          = { fg = p.gray14 },

  -- Gitsigns --
  GitSignsAdd                           = { fg = p.green },
  GitSignsChange                        = { fg = p.blue },
  GitSignsDelete                        = { fg = p.red },
  GitSignsUntracked                     = { fg = p.bg_green },
  GitSignsAddPreview                    = { fg = p.green },
  GitSignsDeletePreview                 = { fg = p.red },
  GitSignsAddInline                     = { fg = p.green },
  GitSignsDeleteInline                  = { fg = p.red },
  GitSignsChangeInline                  = { fg = p.blue },
  GitSignsCurrentLineBlame              = { fg = p.gray10 },

  -- flash --
  FlashBackdrop                         = { fg = p.gray9 },
  FlashMatch                            = { fg = p.superblue, bold = true },
  FlashCurrent                          = { fg = p.superblue, bold = true },
  FlashLabel                            = { fg = p.supergreen, bold = true },

  -- lazy --
  LazyProp                              = { fg = p.green },
  LazyReasonCmd                         = { fg = p.orange },
  LazyReasonEvent                       = { fg = p.yellow },
  LazyReasonFt                          = { fg = p.red },
  LazyReasonImport                      = { fg = p.red },
  LazyReasonKeys                        = { fg = p.green },
  LazyReasonPlugin                      = { fg = p.aqua },
  LazyReasonRequire                     = { fg = p.red },
  LazyReasonRuntime                     = { fg = p.red },
  LazyReasonSource                      = { fg = p.red },
  LazyReasonStart                       = { fg = p.blue },
  LazyNoCond                            = { fg = p.red },

  -- leap --
  LeapLabel                             = { fg = p.supergreen, bold = true, nocombine = true },
  LeapMatch                             = { fg = p.superblue, bold = true, nocombine = true },
  -- LeapBackdrop                          = { fg = p.gray9 },

  -- snacks --
  SnacksInputNormal                     = "NormalFloat",
  SnacksInputBorder                     = { fg = p.gray14, bg = p.gray2 },
  SnacksInputTitle                      = { fg = p.gray14, bg = p.gray2 },

  SnacksPickerBufFlags                  = { fg = p.blue },
  SnacksPickerKeymapRhs                 = { fg = p.gray14 },
  SnacksPickerGitStatus                 = { fg = p.gray14 },
  SnacksPickerDir                       = { fg = p.gray12 },
  SnacksPickerTotals                    = { fg = p.gray12 },
  SnacksPickerMatch                     = { fg = p.supergreen, bold=true },
  SnacksPickerTitle                     = { fg = p.gray14 },
  SnacksPickerBorder                    = { fg = p.gray1, bg = p.gray2 },
  SnacksPickerListCursorLine            = { bg = p.gray4 },
  SnacksPickerPreviewCursorLine         = { bg = p.gray4 },

  -- vimtex --
  texCmd                                = { fg = p.green },
  texCmdClass                           = { fg = p.purple },
  texCmdTitle                           = { fg = p.purple },
  texCmdAuthor                          = { fg = p.purple },
  texCmdPart                            = { fg = p.purple },
  texCmdBib                             = { fg = p.purple },
  texCmdPackage                         = { fg = p.yellow },
  texCmdNew                             = { fg = p.yellow },
  texArgNew                             = { fg = p.orange },
  texPartArgTitle                       = { fg = p.gray17, bold = true },
  texFileArg                            = { fg = p.blue, italic = true },
  texEnvArgName                         = { fg = p.blue, italic = true },
  texMathEnvArgName                     = { fg = p.blue, italic = true },
  texTitleArg                           = { fg = p.yellow, bold = true },
  texAuthorArg                          = { fg = p.blue, italic = true },

  -- render-markdown --
  RenderMarkdownH1   = { fg = p.gray17, bg = p.block_aqua, bold = true },
  RenderMarkdownH1Bg = { fg = p.gray17, bg = p.block_aqua, bold = true },
  RenderMarkdownH2   = { fg = p.gray17, bg = p.block_blue, bold = true },
  RenderMarkdownH2Bg = { fg = p.gray17, bg = p.block_blue, bold = true },
  RenderMarkdownH3   = { fg = p.gray16, bg = p.gray1, bold = true, underline = true },
  RenderMarkdownH3Bg = { fg = p.gray16, bg = p.gray1, bold = true, underline = true },
  RenderMarkdownH4   = { fg = p.gray16, bg = p.gray1, bold = true },
  RenderMarkdownH4Bg = { fg = p.gray16, bg = p.gray1, bold = true },
  RenderMarkdownH5   = { fg = p.gray16, bg = p.gray1 },
  RenderMarkdownH5Bg = { fg = p.gray16, bg = p.gray1 },
  RenderMarkdownH6   = { fg = p.gray16, bg = p.gray1 },
  RenderMarkdownH6Bg = { fg = p.gray16, bg = p.gray1 },
}
