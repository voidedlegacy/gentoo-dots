" tokyonight (night) — palette from folke/tokyonight.nvim, highlight groups from bark
hi clear
if exists('syntax_on') | syntax reset | endif
let g:colors_name = 'tokyonight'
highlight SpecialKey guifg=#565f89
highlight EndOfBuffer guifg=#565f89
highlight TermCursor cterm=reverse gui=reverse
highlight NonText guifg=#565f89
highlight Directory ctermfg=14 guifg=#7aa2f7
highlight ErrorMsg ctermfg=9 guifg=#f7768e guibg=#1a1b26
highlight IncSearch guifg=#1f2335 guibg=#ff9e64
highlight Search ctermfg=0 ctermbg=11 guifg=#1f2335 guibg=#e0af68
highlight CurSearch ctermfg=0 ctermbg=11 guifg=#1f2335 guibg=#ff9e64
highlight MoreMsg ctermfg=14 guifg=#9ece6a
highlight ModeMsg ctermfg=10 guifg=#9ece6a
highlight LineNr guifg=#a9b1d6
highlight LineNrAbove guifg=#565f89
highlight LineNrBelow guifg=#565f89
highlight CursorLineNr cterm=bold guifg=#a9b1d6 guibg=#1f2335
highlight CursorLineSign guifg=#565f89 guibg=#1f2335
highlight CursorLineFold guifg=#7dcfff guibg=#1f2335
highlight Question ctermfg=14 guifg=#7aa2f7
highlight StatusLine cterm=reverse guifg=#a9b1d6 guibg=#283457
highlight StatusLineNC cterm=bold,underline guifg=#565f89 guibg=#1f2335
highlight WinSeparator guifg=#283457 guibg=#283457
highlight VertSplit guifg=#283457 guibg=#283457
highlight Title cterm=bold guifg=#7aa2f7
highlight Visual ctermfg=0 ctermbg=15 guibg=#283457

highlight WarningMsg ctermfg=11 guifg=#f7768e
highlight WildMenu guifg=#f7768e guibg=#e0af68
highlight Folded guifg=#565f89 guibg=#1f2335
highlight FoldColumn guifg=#7dcfff
highlight DiffAdd ctermfg=0 ctermbg=10 guifg=#9ece6a guibg=#1f2335
highlight DiffChange guifg=#bb9af7 guibg=#1f2335
highlight DiffDelete cterm=bold ctermfg=9 guifg=#f7768e guibg=#1f2335
highlight DiffText ctermfg=0 ctermbg=14 guifg=#7aa2f7 guibg=#1f2335
highlight! link DiffTextAdd DiffText
highlight SignColumn guifg=#565f89
highlight Conceal guifg=#7aa2f7
highlight SpellBad cterm=undercurl gui=undercurl guisp=#f7768e
highlight SpellCap cterm=undercurl gui=undercurl guisp=#7aa2f7
highlight SpellRare cterm=undercurl gui=undercurl guisp=#bb9af7
highlight SpellLocal cterm=undercurl gui=undercurl guisp=#7dcfff
highlight Pmenu cterm=reverse guifg=#c0caf5 guibg=#1f2335
highlight PmenuSel cterm=underline,reverse gui=reverse guifg=#c0caf5 guibg=#1f2335
highlight PmenuMatch cterm=bold gui=bold guifg=#c0caf5 guibg=#1f2335
highlight PmenuMatchSel cterm=bold gui=bold,reverse guifg=#c0caf5 guibg=#1f2335
highlight PmenuKind guifg=#c0caf5 guibg=#1f2335
highlight PmenuKindSel gui=reverse guifg=#c0caf5 guibg=#1f2335
highlight PmenuExtra guifg=#c0caf5 guibg=#1f2335
highlight PmenuExtraSel gui=reverse guifg=#c0caf5 guibg=#1f2335
highlight PmenuSbar guibg=#283457
highlight PmenuThumb guibg=#c0caf5
highlight TabLine guifg=#565f89
highlight TabLineSel guifg=#9ece6a
highlight TabLineFill guifg=#565f89

highlight CursorLine guibg=#1f2335
highlight ColorColumn guibg=#16161e
highlight QuickFixLine ctermfg=14 guibg=#1f2335
highlight Whitespace guifg=#565f89
highlight NormalNC guifg=#c0caf5 guibg=#1a1b26
highlight MsgSeparator guifg=#a9b1d6 guibg=#283457
highlight NormalFloat guifg=#c0caf5 guibg=#1f2335
highlight MsgArea guifg=#c0caf5 guibg=#1a1b26
highlight! link FloatBorder NormalFloat
highlight WinBar cterm=bold guifg=#a9b1d6 guibg=#283457
highlight WinBarNC cterm=bold guifg=#565f89 guibg=#1f2335
highlight Cursor guifg=#1a1b26 guibg=#c0caf5
highlight! link FloatTitle Title
highlight! link FloatFooter FloatTitle
highlight! link StatusLineTerm StatusLine
highlight! link StatusLineTermNC StatusLineNC
highlight! link StderrMsg ErrorMsg

highlight RedrawDebugNormal cterm=reverse gui=reverse
highlight Underlined cterm=underline gui=underline
highlight lCursor guifg=#1a1b26 guibg=#c0caf5
highlight CursorIM guifg=#1a1b26 guibg=#c0caf5

highlight Substitute guifg=#1f2335 guibg=#e0af68
highlight VisualNOS guifg=#f7768e
highlight Normal guifg=#c0caf5 guibg=#1a1b26
highlight Character guifg=#f7768e
highlight Constant guifg=#ff9e64
highlight Number guifg=#ff9e64 guibg=#1a1b26
highlight Boolean guifg=#ff9e64
highlight Float guifg=#ff9e64
highlight Conditional guifg=#bb9af7
highlight Statement cterm=bold guifg=#f7768e
highlight Repeat guifg=#e0af68
highlight Label guifg=#e0af68
highlight Keyword guifg=#bb9af7
highlight Exception guifg=#f7768e
highlight Include guifg=#7aa2f7
highlight PreProc guifg=#e0af68
highlight Define guifg=#bb9af7
highlight Macro guifg=#f7768e
highlight PreCondit guifg=#e0af68
highlight StorageClass guifg=#e0af68
highlight Type guifg=#e0af68
highlight Structure guifg=#bb9af7
highlight Typedef guifg=#e0af68
highlight Tag guifg=#e0af68
highlight Special ctermfg=14 guifg=#7dcfff
highlight SpecialChar guifg=#9d7cd8
highlight SpecialComment guifg=#7dcfff
highlight Debug guifg=#f7768e
highlight Ignore guifg=#7dcfff
highlight! link LspCodeLens Comment
highlight! link LspCodeLensSeparator Comment
highlight! link LspInlayHint NonText
highlight! link LspReferenceRead LspReferenceText
highlight LspReferenceText guibg=#283457
highlight! link LspReferenceWrite LspReferenceText
highlight! link LspReferenceTarget LspReferenceText
highlight! link LspSignatureActiveParameter LspReferenceText
highlight! link SnippetTabstop Visual
highlight DiagnosticFloatingError guifg=#f7768e
highlight DiagnosticError ctermfg=9 guifg=#f7768e
highlight DiagnosticFloatingWarn guifg=#bb9af7
highlight DiagnosticWarn ctermfg=11 guifg=#bb9af7
highlight DiagnosticFloatingInfo guifg=#7dcfff
highlight DiagnosticInfo ctermfg=14 guifg=#7dcfff
highlight DiagnosticFloatingHint guifg=#7aa2f7
highlight DiagnosticHint ctermfg=12 guifg=#7aa2f7
highlight DiagnosticFloatingOk guifg=#9ece6a
highlight DiagnosticOk ctermfg=10 guifg=#9ece6a
highlight! link DiagnosticVirtualTextError DiagnosticError
highlight! link DiagnosticVirtualTextWarn DiagnosticWarn
highlight! link DiagnosticVirtualTextInfo DiagnosticInfo
highlight! link DiagnosticVirtualTextHint DiagnosticHint
highlight! link DiagnosticVirtualTextOk DiagnosticOk
highlight! link DiagnosticVirtualLinesError DiagnosticError
highlight! link DiagnosticVirtualLinesWarn DiagnosticWarn
highlight! link DiagnosticVirtualLinesInfo DiagnosticInfo
highlight! link DiagnosticVirtualLinesHint DiagnosticHint
highlight! link DiagnosticVirtualLinesOk DiagnosticOk
highlight! link DiagnosticSignError DiagnosticFloatingError
highlight! link DiagnosticSignWarn DiagnosticFloatingWarn
highlight! link DiagnosticSignInfo DiagnosticFloatingInfo
highlight! link DiagnosticSignHint DiagnosticFloatingHint
highlight! link DiagnosticSignOk DiagnosticFloatingOk
highlight! link DiagnosticUnnecessary Comment
highlight Comment guifg=#565f89
highlight @variable guifg=#c0caf5
highlight! link @variable.builtin Special
highlight! link @variable.parameter.builtin Special
highlight! link @constant Constant
highlight! link @constant.builtin Special
highlight! link @module Structure
highlight! link @module.builtin Special
highlight! link @label Label
highlight! link @string String
highlight String ctermfg=10 guifg=#9ece6a
highlight! link @string.regexp @string.special
highlight! link @string.special SpecialChar
highlight! link @string.escape @string.special
highlight! link @string.special.url Underlined
highlight! link @character Character
highlight! link @character.special SpecialChar
highlight! link @boolean Boolean
highlight! link @number Number
highlight! link @number.float Float
highlight! link @type Type
highlight! link @type.builtin Special
highlight! link @attribute Macro
highlight! link @attribute.builtin Special
highlight! link @property Identifier
highlight Identifier ctermfg=12 guifg=#f7768e
highlight! link @function Function
highlight Function ctermfg=14 guifg=#7aa2f7
highlight! link @function.builtin Special
highlight! link @constructor Special
highlight! link @operator Operator
highlight Operator guifg=#c0caf5
highlight! link @keyword Keyword
highlight! link @punctuation Delimiter
highlight Delimiter guifg=#9d7cd8
highlight! link @punctuation.special Special
highlight! link @comment Comment
highlight! link @comment.error DiagnosticError
highlight! link @comment.warning DiagnosticWarn
highlight! link @comment.note DiagnosticInfo
highlight! link @comment.todo Todo
highlight Todo cterm=bold guifg=#e0af68 guibg=#1f2335
highlight! link @markup Special
highlight @markup.strong cterm=bold gui=bold
highlight! link links @text.strong
highlight @markup.italic cterm=italic gui=italic
highlight! link links @text.emphasis
highlight @markup.strikethrough cterm=strikethrough gui=strikethrough
highlight! link links @text.strike
highlight @markup.underline cterm=underline gui=underline
highlight! link links @text.underline
highlight! link @markup.heading Title
highlight! link @markup.link Underlined

highlight! link @diff.plus Added
highlight Added ctermfg=10 guifg=#9ece6a
highlight! link @diff.minus Removed
highlight Removed ctermfg=9 guifg=#f7768e
highlight! link @diff.delta Changed
highlight Changed ctermfg=14 guifg=#bb9af7
highlight! link @tag Tag
highlight! link @tag.builtin Special
highlight! link @markup.heading.1 markdownH1
highlight @markup.heading.1.delimiter.vimdoc cterm=underdouble,nocombine gui=underdouble,nocombine guifg=bg guibg=bg guisp=fg
highlight! link @markup.heading.2 markdownH2
highlight @markup.heading.2.delimiter.vimdoc cterm=underline,nocombine gui=underline,nocombine guifg=bg guibg=bg guisp=fg

highlight! link @lsp.type.class @type
highlight! link @lsp.type.comment @comment
highlight! link @lsp.type.decorator @attribute
highlight! link @lsp.type.enum @type
highlight! link @lsp.type.enumMember @constant
highlight! link @lsp.type.event @type
highlight! link @lsp.type.function @function
highlight! link @lsp.type.interface @type
highlight! link @lsp.type.keyword @keyword
highlight! link @lsp.type.macro @constant.macro
highlight! link @lsp.type.method @function.method
highlight! link @lsp.type.modifier @type.qualifier
highlight! link @lsp.type.namespace @module
highlight! link @lsp.type.number @number
highlight! link @lsp.type.operator @operator
highlight! link @lsp.type.parameter @variable.parameter
highlight! link @lsp.type.property @property
highlight! link @lsp.type.regexp @string.regexp
highlight! link @lsp.type.string @string
highlight! link @lsp.type.struct @type
highlight! link @lsp.type.type @type
highlight! link @lsp.type.typeParameter @type.definition
highlight @lsp.type.variable guifg=#c0caf5
highlight @lsp.mod.deprecated guifg=#f7768e
highlight DiagnosticDeprecated cterm=strikethrough gui=strikethrough guisp=NvimLightRed
highlight FloatShadow ctermbg=0 guibg=NvimDarkGrey4 blend=80
highlight FloatShadowThrough ctermbg=0 guibg=NvimDarkGrey4 blend=100
highlight MatchParen cterm=bold,underline guibg=#283457
highlight RedrawDebugClear ctermfg=0 ctermbg=11 guibg=NvimDarkYellow
highlight RedrawDebugComposed ctermfg=0 ctermbg=10 guibg=NvimDarkGreen
highlight RedrawDebugRecompose ctermfg=0 ctermbg=9 guibg=NvimDarkRed
highlight Error ctermfg=0 ctermbg=9 guifg=#1a1b26 guibg=#f7768e
highlight DiagnosticUnderlineError cterm=underline gui=underline guisp=#f7768e
highlight DiagnosticUnderlineWarn cterm=underline gui=underline guisp=#bb9af7
highlight DiagnosticUnderlineInfo cterm=underline gui=underline guisp=#7dcfff
highlight DiagnosticUnderlineHint cterm=underline gui=underline guisp=#7aa2f7
highlight DiagnosticUnderlineOk cterm=underline gui=underline guisp=#9ece6a
highlight NvimInternalError ctermfg=9 ctermbg=9 guifg=Red guibg=Red
highlight! link NvimAssignment Operator
highlight! link NvimPlainAssignment NvimAssignment
highlight! link NvimAugmentedAssignment NvimAssignment
highlight! link NvimAssignmentWithAddition NvimAugmentedAssignment
highlight! link NvimAssignmentWithSubtraction NvimAugmentedAssignment
highlight! link NvimAssignmentWithConcatenation NvimAugmentedAssignment
highlight! link NvimOperator Operator
highlight! link NvimUnaryOperator NvimOperator
highlight! link NvimUnaryPlus NvimUnaryOperator
highlight! link NvimUnaryMinus NvimUnaryOperator
highlight! link NvimNot NvimUnaryOperator
highlight! link NvimBinaryOperator NvimOperator
highlight! link NvimComparison NvimBinaryOperator
highlight! link NvimComparisonModifier NvimComparison
highlight! link NvimBinaryPlus NvimBinaryOperator
highlight! link NvimBinaryMinus NvimBinaryOperator
highlight! link NvimConcat NvimBinaryOperator
highlight! link NvimConcatOrSubscript NvimConcat
highlight! link NvimOr NvimBinaryOperator
highlight! link NvimAnd NvimBinaryOperator
highlight! link NvimMultiplication NvimBinaryOperator
highlight! link NvimDivision NvimBinaryOperator
highlight! link NvimMod NvimBinaryOperator
highlight! link NvimTernary NvimOperator
highlight! link NvimTernaryColon NvimTernary
highlight! link NvimParenthesis Delimiter
highlight! link NvimLambda NvimParenthesis
highlight! link NvimNestingParenthesis NvimParenthesis
highlight! link NvimCallingParenthesis NvimParenthesis
highlight! link NvimSubscript NvimParenthesis
highlight! link NvimSubscriptBracket NvimSubscript
highlight! link NvimSubscriptColon NvimSubscript
highlight! link NvimCurly NvimSubscript
highlight! link NvimContainer NvimParenthesis
highlight! link NvimDict NvimContainer
highlight! link NvimList NvimContainer
highlight! link NvimIdentifier Identifier
highlight! link NvimIdentifierScope NvimIdentifier
highlight! link NvimIdentifierScopeDelimiter NvimIdentifier
highlight! link NvimIdentifierName NvimIdentifier
highlight! link NvimIdentifierKey NvimIdentifier
highlight! link NvimColon Delimiter
highlight! link NvimComma Delimiter
highlight! link NvimArrow Delimiter
highlight! link NvimRegister SpecialChar
highlight! link NvimNumber Number
highlight! link NvimFloat NvimNumber
highlight! link NvimNumberPrefix Type
highlight! link NvimOptionSigil Type
highlight! link NvimOptionName NvimIdentifier
highlight! link NvimOptionScope NvimIdentifierScope
highlight! link NvimOptionScopeDelimiter NvimIdentifierScopeDelimiter
highlight! link NvimEnvironmentSigil NvimOptionSigil
highlight! link NvimEnvironmentName NvimIdentifier
highlight! link NvimString String
highlight! link NvimStringBody NvimString
highlight! link NvimStringQuote NvimString
highlight! link NvimStringSpecial SpecialChar
highlight! link NvimSingleQuote NvimStringQuote
highlight! link NvimSingleQuotedBody NvimStringBody
highlight! link NvimSingleQuotedQuote NvimStringSpecial
highlight! link NvimDoubleQuote NvimStringQuote
highlight! link NvimDoubleQuotedBody NvimStringBody
highlight! link NvimDoubleQuotedEscape NvimStringSpecial
highlight! link NvimFigureBrace NvimInternalError
highlight! link NvimSingleQuotedUnknownEscape NvimInternalError
highlight! link NvimSpacing Normal
highlight! link NvimInvalidSingleQuotedUnknownEscape NvimInternalError
highlight! link NvimInvalid Error
highlight! link NvimInvalidAssignment NvimInvalid
highlight! link NvimInvalidPlainAssignment NvimInvalidAssignment
highlight! link NvimInvalidAugmentedAssignment NvimInvalidAssignment
highlight! link NvimInvalidAssignmentWithAddition NvimInvalidAugmentedAssignment
highlight! link NvimInvalidAssignmentWithSubtraction NvimInvalidAugmentedAssignment
highlight! link NvimInvalidAssignmentWithConcatenation NvimInvalidAugmentedAssignment
highlight! link NvimInvalidOperator NvimInvalid
highlight! link NvimInvalidUnaryOperator NvimInvalidOperator
highlight! link NvimInvalidUnaryPlus NvimInvalidUnaryOperator
highlight! link NvimInvalidUnaryMinus NvimInvalidUnaryOperator
highlight! link NvimInvalidNot NvimInvalidUnaryOperator
highlight! link NvimInvalidBinaryOperator NvimInvalidOperator
highlight! link NvimInvalidComparison NvimInvalidBinaryOperator
highlight! link NvimInvalidComparisonModifier NvimInvalidComparison
highlight! link NvimInvalidBinaryPlus NvimInvalidBinaryOperator
highlight! link NvimInvalidBinaryMinus NvimInvalidBinaryOperator
highlight! link NvimInvalidConcat NvimInvalidBinaryOperator
highlight! link NvimInvalidConcatOrSubscript NvimInvalidConcat
highlight! link NvimInvalidOr NvimInvalidBinaryOperator
highlight! link NvimInvalidAnd NvimInvalidBinaryOperator
highlight! link NvimInvalidMultiplication NvimInvalidBinaryOperator
highlight! link NvimInvalidDivision NvimInvalidBinaryOperator
highlight! link NvimInvalidMod NvimInvalidBinaryOperator
highlight! link NvimInvalidTernary NvimInvalidOperator
highlight! link NvimInvalidTernaryColon NvimInvalidTernary
highlight! link NvimInvalidDelimiter NvimInvalid
highlight! link NvimInvalidParenthesis NvimInvalidDelimiter
highlight! link NvimInvalidLambda NvimInvalidParenthesis
highlight! link NvimInvalidNestingParenthesis NvimInvalidParenthesis
highlight! link NvimInvalidCallingParenthesis NvimInvalidParenthesis
highlight! link NvimInvalidSubscript NvimInvalidParenthesis
highlight! link NvimInvalidSubscriptBracket NvimInvalidSubscript
highlight! link NvimInvalidSubscriptColon NvimInvalidSubscript
highlight! link NvimInvalidCurly NvimInvalidSubscript
highlight! link NvimInvalidContainer NvimInvalidParenthesis
highlight! link NvimInvalidDict NvimInvalidContainer
highlight! link NvimInvalidList NvimInvalidContainer
highlight! link NvimInvalidValue NvimInvalid
highlight! link NvimInvalidIdentifier NvimInvalidValue
highlight! link NvimInvalidIdentifierScope NvimInvalidIdentifier
highlight! link NvimInvalidIdentifierScopeDelimiter NvimInvalidIdentifier
highlight! link NvimInvalidIdentifierName NvimInvalidIdentifier
highlight! link NvimInvalidIdentifierKey NvimInvalidIdentifier
highlight! link NvimInvalidColon NvimInvalidDelimiter
highlight! link NvimInvalidComma NvimInvalidDelimiter
highlight! link NvimInvalidArrow NvimInvalidDelimiter
highlight! link NvimInvalidRegister NvimInvalidValue
highlight! link NvimInvalidNumber NvimInvalidValue
highlight! link NvimInvalidFloat NvimInvalidNumber
highlight! link NvimInvalidNumberPrefix NvimInvalidNumber
highlight! link NvimInvalidOptionSigil NvimInvalidIdentifier
highlight! link NvimInvalidOptionName NvimInvalidIdentifier
highlight! link NvimInvalidOptionScope NvimInvalidIdentifierScope
highlight! link NvimInvalidOptionScopeDelimiter NvimInvalidIdentifierScopeDelimiter
highlight! link NvimInvalidEnvironmentSigil NvimInvalidOptionSigil
highlight! link NvimInvalidEnvironmentName NvimInvalidIdentifier
highlight! link NvimInvalidString NvimInvalidValue
highlight! link NvimInvalidStringBody NvimStringBody
highlight! link NvimInvalidStringQuote NvimInvalidString
highlight! link NvimInvalidStringSpecial NvimStringSpecial
highlight! link NvimInvalidSingleQuote NvimInvalidStringQuote
highlight! link NvimInvalidSingleQuotedBody NvimInvalidStringBody
highlight! link NvimInvalidSingleQuotedQuote NvimInvalidStringSpecial
highlight! link NvimInvalidDoubleQuote NvimInvalidStringQuote
highlight! link NvimInvalidDoubleQuotedBody NvimInvalidStringBody
highlight! link NvimInvalidDoubleQuotedEscape NvimInvalidStringSpecial
highlight! link NvimInvalidDoubleQuotedUnknownEscape NvimInvalidValue
highlight! link NvimInvalidFigureBrace NvimInvalidDelimiter
highlight! link NvimInvalidSpacing ErrorMsg
highlight! link NvimDoubleQuotedUnknownEscape NvimInvalidValue
highlight! link CccFloatNormal NormalFloat
highlight! link CccFloatBorder FloatBorder
highlight MiniTablineCurrent gui=bold guifg=#c0caf5 guibg=#283457
highlight MiniTablineVisible gui=bold guifg=#c0caf5 guibg=#1f2335
highlight MiniTablineHidden guifg=#a9b1d6
highlight MiniTablineModifiedCurrent gui=bold guifg=#283457 guibg=#c0caf5
highlight MiniTablineModifiedVisible gui=bold guifg=#283457 guibg=#a9b1d6
highlight MiniTablineModifiedHidden guifg=#c0caf5 guibg=#1f2335
highlight MiniTablineTabpagesection gui=bold guifg=#1f2335 guibg=#e0af68

highlight MiniTablineTrunc gui=bold guifg=#c0caf5 guibg=#1f2335
highlight MiniIconsAzure guifg=#7aa2f7
highlight MiniIconsBlue guifg=#9d7cd8
highlight MiniIconsCyan guifg=#7dcfff
highlight MiniIconsGreen guifg=#9ece6a
highlight MiniIconsGrey guifg=#c0caf5
highlight MiniIconsOrange guifg=#ff9e64
highlight MiniIconsPurple guifg=#bb9af7
highlight MiniIconsRed guifg=#f7768e
highlight MiniIconsYellow guifg=#e0af68
highlight! link MiniSurround IncSearch
highlight! link MiniCompletionActiveParameter LspSignatureActiveParameter
highlight! link MiniCompletionInfoBorderOutdated DiagnosticFloatingWarn
highlight MiniSnippetsCurrent cterm=underdouble gui=underdouble guisp=#bb9af7
highlight MiniSnippetsCurrentReplace cterm=underdouble gui=underdouble guisp=#f7768e
highlight MiniSnippetsFinal cterm=underdouble gui=underdouble guisp=#9ece6a
highlight MiniSnippetsUnvisited cterm=underdouble gui=underdouble guisp=#7aa2f7
highlight MiniSnippetsVisited cterm=underdouble gui=underdouble guisp=#7dcfff
highlight! link MiniFilesBorder NormalFloat
highlight! link MiniFilesBorderModified DiagnosticFloatingWarn
highlight MiniFilesCursorLine guibg=#283457
highlight! link MiniFilesDirectory Directory
highlight MiniFilesFile guifg=#c0caf5
highlight! link MiniFilesNormal NormalFloat
highlight MiniFilesTitle guifg=#7aa2f7 guibg=#1f2335
highlight MiniFilesTitleFocused gui=bold guifg=#7aa2f7 guibg=#1f2335
highlight TermCursorNC gui=reverse
highlight Bold gui=bold
highlight Italic gui=italic
highlight TooLong guifg=#f7768e
highlight diffAdded guifg=#9ece6a
highlight diffChanged guifg=#bb9af7
highlight diffFile guifg=#ff9e64
highlight diffLine guifg=#7dcfff
highlight diffRemoved guifg=#f7768e
highlight gitcommitBranch gui=bold guifg=#ff9e64
highlight! link gitcommitComment Comment
highlight! link gitcommitDiscarded Comment
highlight gitcommitDiscardedFile gui=bold guifg=#f7768e
highlight gitcommitDiscardedType guifg=#7aa2f7
highlight gitcommitHeader guifg=#bb9af7
highlight gitcommitOverflow guifg=#f7768e
highlight! link gitcommitSelected Comment
highlight gitcommitSelectedFile gui=bold guifg=#9ece6a
highlight! link gitcommitSelectedType gitcommitDiscardedType
highlight gitcommitSummary guifg=#9ece6a
highlight! link gitcommitUnmergedFile gitcommitDiscardedFile
highlight! link gitcommitUnmergedType gitcommitDiscardedType
highlight! link gitcommitUntracked Comment
highlight gitcommitUntrackedFile guifg=#e0af68
highlight markdownH1 guifg=#ff9e64
highlight markdownH2 guifg=#e0af68
highlight markdownH3 guifg=#9ece6a
highlight markdownH4 guifg=#7dcfff
highlight markdownH5 guifg=#7aa2f7
highlight markdownH6 guifg=#9d7cd8
highlight @keyword.return guifg=#f7768e
highlight @symbol guifg=#bb9af7

highlight @text.strong gui=bold
highlight @text.emphasis gui=italic
highlight @text.strike gui=strikethrough
highlight! link @text.underline Underlined
highlight! link @markup.heading.3 markdownH3
highlight! link @markup.heading.4 markdownH4
highlight! link @markup.heading.5 markdownH5
highlight! link @markup.heading.6 markdownH6
highlight! link @string.special.vimdoc SpecialChar
highlight @variable.parameter.vimdoc guifg=#ff9e64
highlight MiniAnimateCursor gui=reverse,nocombine
highlight! link MiniAnimateNormalFloat NormalFloat
highlight! link MiniClueBorder NormalFloat
highlight! link MiniClueDescGroup DiagnosticFloatingWarn
highlight! link MiniClueDescSingle NormalFloat
highlight! link MiniClueNextKey DiagnosticFloatingHint
highlight! link MiniClueNextKeyWithPostkeys DiagnosticFloatingError
highlight! link MiniClueSeparator DiagnosticFloatingInfo
highlight MiniClueTitle gui=bold guifg=#7aa2f7 guibg=#1f2335
highlight MiniCursorword gui=underline
highlight MiniCursorwordCurrent gui=underline
highlight! link MiniDepsChangeAdded diffAdded
highlight! link MiniDepsChangeRemoved diffRemoved
highlight! link MiniDepsHint DiagnosticHint
highlight! link MiniDepsInfo DiagnosticInfo
highlight! link MiniDepsMsgBreaking DiagnosticWarn
highlight! link MiniDepsPlaceholder Comment
highlight! link MiniDepsTitle Title
highlight! link MiniDepsTitleError DiffDelete
highlight! link MiniDepsTitleSame DiffText
highlight! link MiniDepsTitleUpdate DiffAdd
highlight MiniDiffSignAdd guifg=#9ece6a guibg=#1f2335
highlight MiniDiffSignChange guifg=#bb9af7 guibg=#1f2335
highlight MiniDiffSignDelete guifg=#f7768e guibg=#1f2335
highlight! link MiniDiffOverAdd DiffAdd
highlight! link MiniDiffOverChange DiffText
highlight! link MiniDiffOverChangeBuf MiniDiffOverChange
highlight! link MiniDiffOverContext DiffChange

highlight! link MiniDiffOverDelete DiffDelete
highlight MiniHipatternsFixme gui=bold guifg=#1a1b26 guibg=#f7768e
highlight MiniHipatternsHack gui=bold guifg=#1a1b26 guibg=#bb9af7
highlight MiniHipatternsNote gui=bold guifg=#1a1b26 guibg=#7aa2f7
highlight MiniHipatternsTodo gui=bold guifg=#1a1b26 guibg=#7dcfff
highlight MiniIndentscopeSymbol guifg=#9d7cd8
highlight MiniIndentscopeSymbolOff guifg=#f7768e
highlight! link MiniJump SpellRare
highlight! link MiniJump2dDim Comment
highlight MiniJump2dSpot gui=bold,nocombine guifg=#c0caf5 guibg=#1f2335
highlight MiniJump2dSpotAhead gui=nocombine guifg=#c0caf5 guibg=#1a1b26
highlight! link MiniJump2dSpotUnique MiniJump2dSpot
highlight MiniMapNormal guifg=#c0caf5 guibg=#1f2335
highlight MiniMapSymbolCount guifg=#7dcfff
highlight MiniMapSymbolLine guifg=#7aa2f7
highlight MiniMapSymbolView guifg=#9d7cd8
highlight! link MiniNotifyBorder NormalFloat
highlight! link MiniNotifyLspProgress MiniNotifyNormal
highlight! link MiniNotifyNormal NormalFloat
highlight! link MiniNotifyTitle FloatTitle
highlight! link MiniOperatorsExchangeFrom IncSearch
highlight! link MiniPickBorder NormalFloat
highlight MiniPickBorderBusy guifg=#bb9af7 guibg=#1f2335
highlight MiniPickBorderText gui=bold guifg=#7aa2f7 guibg=#1f2335
highlight MiniPickCursor gui=nocombine blend=100
highlight! link MiniPickIconDirectory Directory
highlight MiniPickIconFile guifg=#c0caf5
highlight! link MiniPickHeader DiagnosticFloatingHint
highlight MiniPickMatchCurrent guibg=#283457
highlight MiniPickMatchMarked guibg=#565f89
highlight! link MiniPickMatchRanges DiagnosticFloatingHint
highlight! link MiniPickNormal NormalFloat
highlight MiniPickPreviewLine guibg=#283457
highlight! link MiniPickPreviewRegion IncSearch
highlight! link MiniPickPrompt MiniPickMatchRanges
highlight MiniPickPromptCaret guifg=#9ece6a guibg=#1f2335
highlight MiniPickPromptPrefix guifg=#9ece6a guibg=#1f2335

highlight MiniStarterFooter guifg=#7aa2f7
highlight MiniStarterHeader guifg=#7aa2f7
highlight! link MiniStarterInactive Comment
highlight MiniStarterItem guifg=#c0caf5
highlight MiniStarterItemBullet guifg=#9d7cd8
highlight MiniStarterItemPrefix gui=bold guifg=#f7768e
highlight MiniStarterSection guifg=#9d7cd8
highlight MiniStarterQuery gui=bold guifg=#9ece6a
highlight MiniStatuslineDevinfo guifg=#a9b1d6 guibg=#283457
highlight! link MiniStatuslineFileinfo MiniStatuslineDevinfo
highlight MiniStatuslineFilename guifg=#565f89 guibg=#1f2335
highlight! link MiniStatuslineInactive StatusLineNC
highlight MiniStatuslineModeCommand gui=bold guifg=#1a1b26 guibg=#f7768e
highlight MiniStatuslineModeInsert gui=bold guifg=#1a1b26 guibg=#7aa2f7
highlight MiniStatuslineModeNormal gui=bold guifg=#1a1b26 guibg=#c0caf5
highlight MiniStatuslineModeOther gui=bold guifg=#1a1b26 guibg=#565f89
highlight MiniStatuslineModeReplace gui=bold guifg=#1a1b26 guibg=#bb9af7
highlight MiniStatuslineModeVisual gui=bold guifg=#1a1b26 guibg=#9ece6a
highlight MiniTestEmphasis gui=bold
highlight MiniTestFail gui=bold guifg=#f7768e
highlight MiniTestPass gui=bold guifg=#9ece6a
highlight! link MiniTrailspace Error
highlight BufferLineBuffer guifg=#a9b1d6
highlight BufferLineBufferSelected gui=bold guifg=#c0caf5
highlight BufferLineBufferVisible guifg=#c0caf5
highlight! link BufferLineCloseButton BufferLineBackground

highlight! link BufferLineCloseButtonSelected BufferLineBufferSelected
highlight! link BufferLineCloseButtonVisible BufferLineBufferVisible
highlight! link BufferLineFill Normal
highlight BufferLineTab guifg=#1a1b26 guibg=#e0af68
highlight BufferLineTabSelected gui=bold guifg=#1a1b26 guibg=#e0af68
highlight HydraRed guifg=#f7768e
highlight HydraBlue guifg=#7aa2f7
highlight HydraAmaranth guifg=#bb9af7
highlight HydraTeal guifg=#9ece6a
highlight HydraPink guifg=#ff9e64
highlight! link HydraHint NormalFloat
highlight Beacon guibg=#c0caf5
highlight LazyButton guibg=#1f2335
highlight LazyButtonActive guibg=#283457
highlight! link LazyDimmed Comment
highlight LazyH1 gui=bold guibg=#283457
highlight NoiceCmdlinePopupBorder guifg=#7aa2f7
highlight NoiceConfirmBorder guifg=#bb9af7
highlight TroubleCount gui=bold guifg=#9ece6a
highlight TroubleFoldIcon guifg=#c0caf5
highlight TroubleIndent guifg=#283457
highlight TroubleLocation guifg=#a9b1d6
highlight! link TroubleSignError DiagnosticError
highlight! link TroubleSignHint DiagnosticHint
highlight! link TroubleSignInformation DiagnosticInfo
highlight! link TroubleSignOther DiagnosticInfo
highlight! link TroubleSignWarning DiagnosticWarn
highlight TroubleText guifg=#c0caf5
highlight! link TroubleTextError TroubleText
highlight! link TroubleTextHint TroubleText
highlight! link TroubleTextInformation TroubleText
highlight! link TroubleTextWarning TroubleText
highlight WhichKey guifg=#7aa2f7
highlight WhichKeyDesc guifg=#c0caf5
highlight WhichKeyFloat guifg=#c0caf5 guibg=#1f2335
highlight WhichKeyGroup guifg=#bb9af7
highlight WhichKeySeparator guifg=#9ece6a guibg=#1f2335
highlight WhichKeyValue guifg=#565f89
highlight LeapMatch gui=bold,underline,nocombine guifg=#bb9af7
highlight LeapLabel gui=bold,nocombine guifg=#f7768e
highlight LeapLabelSelected gui=bold,nocombine guifg=#ff9e64
highlight! link LeapBackdrop Comment
highlight LightspeedLabel gui=bold,underline guifg=#bb9af7
highlight LightspeedLabelDistant gui=bold,underline guifg=#7aa2f7
highlight LightspeedShortcut gui=bold guifg=#c0caf5
highlight LightspeedMaskedChar guifg=#a9b1d6
highlight LightspeedUnlabeledMatch gui=bold guifg=#c0caf5
highlight! link LightspeedGreyWash Comment
highlight! link LightspeedUniqueChar LightspeedUnlabeledMatch
highlight! link LightspeedOneCharMatch LightspeedShortcut
highlight! link LightspeedPendingOpArea IncSearch
highlight! link LightspeedCursor Cursor
highlight! link DashboardCenter Delimiter
highlight! link DashboardFooter Title
highlight! link DashboardHeader Title
highlight! link DashboardShortCut WarningMsg
highlight LspSagaCodeActionBorder guifg=#9d7cd8
highlight LspSagaCodeActionContent guifg=#c0caf5
highlight LspSagaCodeActionTitle gui=bold guifg=#7aa2f7
highlight Definitions guifg=#9ece6a
highlight DefinitionsIcon guifg=#7aa2f7
highlight FinderParam guifg=#f7768e
highlight FinderVirtText guifg=#ff9e64
highlight LspSagaAutoPreview guifg=#9d7cd8
highlight LspSagaFinderSelection guifg=#e0af68
highlight LspSagaLspFinderBorder guifg=#9d7cd8
highlight References guifg=#9ece6a
highlight ReferencesIcon guifg=#7aa2f7
highlight TargetFileName guifg=#c0caf5
highlight FinderSpinner guifg=#9ece6a
highlight FinderSpinnerBorder guifg=#9d7cd8
highlight! link FinderSpinnerTitle Title
highlight LspSagaDefPreviewBorder guifg=#9d7cd8
highlight LspSagaHoverBorder guifg=#9d7cd8
highlight LspSagaRenameBorder guifg=#9d7cd8
highlight LspSagaDiagnosticBorder guifg=#9d7cd8
highlight! link LspSagaDiagnosticHeader Title
highlight LspSagaDiagnosticSource guifg=#bb9af7
highlight! link LspSagaBorderTitle Title
highlight LspSagaSignatureHelpBorder guifg=#9d7cd8
highlight LSOutlinePreviewBorder guifg=#9d7cd8
highlight OutlineDetail guifg=#565f89
highlight OutlineFoldPrefix guifg=#f7768e
highlight OutlineIndentEvn guifg=#a9b1d6
highlight OutlineIndentOdd guifg=#c0caf5
highlight RainbowDelimiterBlue guifg=#7aa2f7
highlight RainbowDelimiterCyan guifg=#7dcfff
highlight RainbowDelimiterGreen guifg=#9ece6a
highlight RainbowDelimiterOrange guifg=#ff9e64
highlight RainbowDelimiterRed guifg=#f7768e
highlight RainbowDelimiterViolet guifg=#bb9af7
highlight RainbowDelimiterYellow guifg=#e0af68
highlight CmpItemAbbr guifg=#c0caf5
highlight CmpItemAbbrDeprecated guifg=#565f89
highlight CmpItemAbbrMatch gui=bold guifg=#e0af68
highlight CmpItemAbbrMatchFuzzy gui=bold guifg=#e0af68
highlight CmpItemKind guifg=#9d7cd8 guibg=#1f2335
highlight CmpItemMenu guifg=#c0caf5 guibg=#1f2335
highlight! link CmpItemKindClass Type
highlight! link CmpItemKindColor Special
highlight! link CmpItemKindConstant Constant
highlight! link CmpItemKindConstructor Type
highlight! link CmpItemKindEnum Structure
highlight! link CmpItemKindEnumMember Structure
highlight! link CmpItemKindEvent Exception
highlight! link CmpItemKindField Structure
highlight! link CmpItemKindFile Tag
highlight! link CmpItemKindFolder Directory
highlight! link CmpItemKindFunction Function
highlight! link CmpItemKindInterface Structure
highlight! link CmpItemKindKeyword Keyword
highlight! link CmpItemKindMethod Function
highlight! link CmpItemKindModule Structure
highlight! link CmpItemKindOperator Operator
highlight! link CmpItemKindProperty Structure
highlight! link CmpItemKindReference Tag
highlight! link CmpItemKindSnippet Special
highlight! link CmpItemKindStruct Structure
highlight! link CmpItemKindText Statement
highlight! link CmpItemKindTypeParameter Type
highlight! link CmpItemKindUnit Special
highlight! link CmpItemKindValue Identifier
highlight! link CmpItemKindVariable Delimiter
highlight! link FzfLuaBufFlagAlt Special
highlight! link FzfLuaBufFlagCur CursorLineNr
highlight! link FzfLuaBufNr DiagnosticHint
highlight! link FzfLuaHeaderBind DiagnosticWarn
highlight! link FzfLuaHeaderText DiagnosticInfo
highlight! link FzfLuaLiveSym DiagnosticHint
highlight! link FzfLuaPathColNr DiagnosticHint
highlight! link FzfLuaPathLineNr DiagnosticInfo
highlight! link FzfLuaTabMarker DiagnosticHint
highlight! link FzfLuaTabTitle Title
highlight! link FzfLuaTitle FloatTitle
highlight Sneak guifg=#1a1b26 guibg=#bb9af7
highlight SneakScope guifg=#1a1b26 guibg=#c0caf5
highlight SneakLabel gui=bold guifg=#1a1b26 guibg=#bb9af7
highlight! link BqfPreviewFloat NormalFloat
highlight BqfPreviewTitle guifg=#7aa2f7 guibg=#1f2335
highlight BqfSign guifg=#7dcfff guibg=#1f2335
highlight GitSignsAdd guifg=#9ece6a guibg=#1f2335
highlight! link GitSignsAddLn GitSignsAdd
highlight! link GitSignsAddInline GitSignsAdd
highlight GitSignsChange guifg=#bb9af7 guibg=#1f2335
highlight! link GitSignsChangeLn GitSignsChange
highlight! link GitSignsChangeInline GitSignsChange
highlight GitSignsDelete guifg=#f7768e guibg=#1f2335
highlight! link GitSignsDeleteLn GitSignsDelete
highlight! link GitSignsDeleteInline GitSignsDelete
highlight GitSignsUntracked guifg=#7aa2f7 guibg=#1f2335
highlight! link GitSignsUntrackedLn GitSignsUntracked
highlight! link GitSignsUntrackedInline GitSignsUntracked
highlight IndentBlanklineChar gui=nocombine guifg=#283457
highlight IndentBlanklineContextChar gui=nocombine guifg=#9d7cd8
highlight IndentBlanklineContextStart gui=underline,nocombine guisp=#9d7cd8
highlight IndentBlanklineIndent1 gui=nocombine guifg=#f7768e
highlight IndentBlanklineIndent2 gui=nocombine guifg=#ff9e64
highlight IndentBlanklineIndent3 gui=nocombine guifg=#e0af68
highlight IndentBlanklineIndent4 gui=nocombine guifg=#9ece6a
highlight IndentBlanklineIndent5 gui=nocombine guifg=#7dcfff
highlight IndentBlanklineIndent6 gui=nocombine guifg=#7aa2f7
highlight IndentBlanklineIndent7 gui=nocombine guifg=#bb9af7
highlight IndentBlanklineIndent8 gui=nocombine guifg=#9d7cd8
highlight RenderMarkdownBullet guifg=#bb9af7
highlight! link RenderMarkdownChecked DiagnosticOk
highlight RenderMarkdownCode guibg=#1f2335

highlight RenderMarkdownDash guifg=#bb9af7
highlight RenderMarkdownH1 guifg=#ff9e64
highlight RenderMarkdownH1Bg guibg=#1f2335
highlight RenderMarkdownH2 guifg=#e0af68
highlight RenderMarkdownH2Bg guibg=#1f2335
highlight RenderMarkdownH3 guifg=#9ece6a
highlight RenderMarkdownH3Bg guibg=#1f2335
highlight RenderMarkdownH4 guifg=#7dcfff
highlight RenderMarkdownH4Bg guibg=#1f2335
highlight RenderMarkdownH5 guifg=#7aa2f7
highlight RenderMarkdownH5Bg guibg=#1f2335
highlight RenderMarkdownH6 guifg=#9d7cd8
highlight RenderMarkdownH6Bg guibg=#1f2335
highlight! link RenderMarkdownTodo Todo
highlight! link RenderMarkdownUnchecked DiagnosticWarn
highlight! link CocCodeLens LspCodeLens
highlight! link CocDisabled Comment
highlight! link CocFadeOut Comment
highlight CocMarkdownLink guifg=#9d7cd8
highlight CocMenuSel guibg=#283457
highlight! link CocNotificationProgress CocMarkdownLink
highlight! link CocPumVirtualText CocMarkdownLink
highlight CocSearch guifg=#e0af68
highlight CocSelectedText guifg=#f7768e
highlight! link NeogitCommitViewHeader Special
highlight! link NeogitDiffAddHighlight DiffAdd
highlight! link NeogitDiffAdd DiffAdd
highlight! link NeogitDiffDeleteHighlight DiffDelete
highlight! link NeogitDiffDelete DiffDelete
highlight! link NeogitFold FoldColumn
highlight NeogitHunkHeader guifg=#7aa2f7
highlight NeogitHunkHeaderHighlight gui=bold guifg=#7aa2f7
highlight! link NeogitNotificationError DiagnosticError
highlight! link NeogitNotificationInfo DiagnosticInfo
highlight! link NeogitNotificationWarning DiagnosticWarn
highlight NeoTreeDimText guifg=#565f89
highlight NeoTreeDotfile guifg=#a9b1d6
highlight! link NeoTreeFadeText1 NeoTreeDimText
highlight NeoTreeFadeText2 guifg=#283457
highlight NeoTreeGitAdded guifg=#9ece6a
highlight NeoTreeGitConflict gui=bold guifg=#f7768e
highlight NeoTreeGitDeleted guifg=#f7768e
highlight NeoTreeGitModified guifg=#bb9af7
highlight NeoTreeGitUnstaged guifg=#f7768e
highlight NeoTreeGitUntracked guifg=#e0af68
highlight NeoTreeMessage guifg=#c0caf5 guibg=#1f2335
highlight NeoTreeModified guifg=#c0caf5
highlight NeoTreeRootName gui=bold guifg=#7aa2f7
highlight NeoTreeTabInactive guifg=#a9b1d6
highlight NeoTreeTabSeparatorActive guifg=#565f89 guibg=#283457
highlight NeoTreeTabSeparatorInactive guifg=#1f2335 guibg=#1f2335
highlight TelescopeBorder guifg=#9d7cd8
highlight TelescopeMatching guifg=#e0af68
highlight TelescopeMultiSelection gui=bold guibg=#1f2335
highlight TelescopeSelection gui=bold guibg=#1f2335
highlight NvimTreeExecFile gui=bold guifg=#9ece6a
highlight NvimTreeFolderIcon guifg=#565f89
highlight NvimTreeGitDeleted guifg=#f7768e
highlight NvimTreeGitDirty guifg=#f7768e
highlight NvimTreeGitMerge guifg=#7dcfff
highlight NvimTreeGitNew guifg=#e0af68
highlight NvimTreeGitRenamed guifg=#bb9af7
highlight NvimTreeGitStaged guifg=#9ece6a
highlight NvimTreeImageFile gui=bold guifg=#bb9af7
highlight! link NvimTreeIndentMarker NvimTreeFolderIcon
highlight! link NvimTreeOpenedFile NvimTreeExecFile
highlight! link NvimTreeRootFolder NvimTreeGitRenamed
highlight NvimTreeSpecialFile gui=bold,underline guifg=#7aa2f7
highlight NvimTreeSymlink gui=bold guifg=#9d7cd8
highlight NvimTreeWindowPicker gui=bold guifg=#c0caf5 guibg=#1f2335
highlight! link HelpviewHeading1 markdownH1
highlight! link HelpviewHeading2 markdownH2
highlight! link HelpviewHeading3 markdownH3
highlight! link HelpviewHeading4 markdownH4
highlight HelpviewMentionlink gui=underline
highlight HelpviewOptionlink gui=underline guifg=#7aa2f7
highlight HelpviewTaglink gui=bold guifg=#e0af68
highlight! link HelpviewTitle Title
highlight MarkviewPalette0 guifg=#bb9af7 guibg=#1a1b26
highlight MarkviewPalette0Fg guifg=#bb9af7
highlight MarkviewPalette0Bg guibg=#1a1b26
highlight MarkviewPalette0Sign guifg=#bb9af7
highlight MarkviewPalette1 guifg=#f7768e guibg=#1a1b26
highlight MarkviewPalette1Fg guifg=#f7768e
highlight MarkviewPalette1Bg guibg=#1a1b26
highlight MarkviewPalette1Sign guifg=#f7768e
highlight MarkviewPalette2 guifg=#ff9e64 guibg=#1a1b26
highlight MarkviewPalette2Fg guifg=#ff9e64
highlight MarkviewPalette2Bg guibg=#1a1b26
highlight MarkviewPalette2Sign guifg=#ff9e64
highlight MarkviewPalette3 guifg=#e0af68 guibg=#1a1b26
highlight MarkviewPalette3Fg guifg=#e0af68
highlight MarkviewPalette3Bg guibg=#1a1b26
highlight MarkviewPalette3Sign guifg=#e0af68
highlight MarkviewPalette4 guifg=#9ece6a guibg=#1a1b26
highlight MarkviewPalette4Fg guifg=#9ece6a
highlight MarkviewPalette4Bg guibg=#1a1b26
highlight MarkviewPalette4Sign guifg=#9ece6a
highlight MarkviewPalette5 guifg=#7dcfff guibg=#1a1b26
highlight MarkviewPalette5Fg guifg=#7dcfff
highlight MarkviewPalette5Bg guibg=#1a1b26
highlight MarkviewPalette5Sign guifg=#7dcfff
highlight MarkviewPalette6 guifg=#7aa2f7 guibg=#1a1b26
highlight MarkviewPalette6Fg guifg=#7aa2f7
highlight MarkviewPalette6Bg guibg=#1a1b26
highlight MarkviewPalette6Sign guifg=#7aa2f7
highlight MarkviewPalette7 guifg=#9d7cd8 guibg=#1a1b26
highlight MarkviewPalette7Fg guifg=#9d7cd8
highlight MarkviewPalette7Bg guibg=#1a1b26
highlight MarkviewPalette7Sign guifg=#9d7cd8
highlight HopNextKey gui=bold,nocombine guifg=#bb9af7
highlight HopNextKey1 gui=bold,nocombine guifg=#f7768e
highlight HopNextKey2 gui=bold,nocombine guifg=#a9b1d6
highlight HopPreview gui=bold,nocombine guifg=#ff9e64
highlight! link HopUnmatched Comment
highlight! link DapUIScope Title
highlight! link DapUIType Type
highlight DapUIModifiedValue gui=bold guifg=#bb9af7
highlight! link DapUIDecoration Title
highlight! link DapUIThread String
highlight! link DapUIStoppedThread Title
highlight! link DapUISource Directory
highlight! link DapUILineNumber Title
highlight! link DapUIFloatBorder SpecialChar
highlight! link DapUIWatchesEmpty ErrorMsg
highlight! link DapUIWatchesValue String
highlight! link DapUIWatchesError DiagnosticError
highlight! link DapUIBreakpointsPath Directory
highlight! link DapUIBreakpointsInfo DiagnosticInfo
highlight DapUIBreakpointsCurrentLine gui=bold guifg=#9ece6a
highlight! link DapUIBreakpointsDisabledLine Comment
highlight NotifyDEBUGBorder guifg=#565f89
highlight! link NotifyDEBUGIcon NotifyDEBUGBorder
highlight! link NotifyDEBUGTitle NotifyDEBUGBorder
highlight NotifyERRORBorder guifg=#f7768e
highlight! link NotifyERRORIcon NotifyERRORBorder
highlight! link NotifyERRORTitle NotifyERRORBorder
highlight NotifyINFOBorder guifg=#7dcfff
highlight! link NotifyINFOIcon NotifyINFOBorder
highlight! link NotifyINFOTitle NotifyINFOBorder
highlight NotifyTRACEBorder guifg=#7aa2f7
highlight! link NotifyTRACEIcon NotifyTRACEBorder
highlight! link NotifyTRACETitle NotifyTRACEBorder
highlight NotifyWARNBorder guifg=#bb9af7
highlight! link NotifyWARNIcon NotifyWARNBorder
highlight! link NotifyWARNTitle NotifyWARNBorder
highlight PounceMatch gui=bold,nocombine guifg=#1a1b26 guibg=#c0caf5
highlight PounceGap gui=bold,nocombine guifg=#1a1b26 guibg=#565f89
highlight PounceAccept gui=bold,nocombine guifg=#1a1b26 guibg=#f7768e
highlight PounceAcceptBest gui=bold,nocombine guifg=#1a1b26 guibg=#9ece6a
highlight BufferCurrent gui=bold guifg=#c0caf5 guibg=#283457
highlight BufferCurrentIcon guibg=#283457
highlight! link BufferCurrentIndex BufferCurrentIcon
highlight BufferCurrentMod gui=bold guifg=#f7768e guibg=#283457
highlight! link BufferCurrentSign BufferCurrent
highlight BufferCurrentTarget gui=bold guifg=#bb9af7 guibg=#283457
highlight BufferInactive guifg=#a9b1d6 guibg=#1f2335
highlight BufferInactiveIcon guibg=#1f2335
highlight! link BufferInactiveIndex BufferInactiveIcon
highlight BufferInactiveMod guifg=#f7768e guibg=#1f2335
highlight! link BufferInactiveSign BufferInactive
highlight BufferInactiveTarget gui=bold guifg=#bb9af7 guibg=#1f2335
highlight! link BufferOffset Normal
highlight BufferTabpages gui=bold guifg=#1f2335 guibg=#e0af68
highlight! link BufferTabpageFill Normal
highlight BufferVisible gui=bold guifg=#c0caf5 guibg=#1f2335
highlight BufferVisibleIcon guibg=#1f2335
highlight! link BufferVisibleIndex BufferVisibleIcon
highlight BufferVisibleMod gui=bold guifg=#f7768e guibg=#1f2335
highlight! link BufferVisibleSign BufferVisible
highlight BufferVisibleTarget gui=bold guifg=#bb9af7 guibg=#1f2335
highlight MasonError guifg=#f7768e
highlight MasonHeader gui=bold guifg=#1a1b26 guibg=#7aa2f7
highlight MasonHeaderSecondary gui=bold guifg=#1a1b26 guibg=#9d7cd8
highlight! link MasonHeading Bold
highlight MasonHighlight guifg=#9d7cd8
highlight MasonHighlightBlock guifg=#1a1b26 guibg=#9d7cd8
highlight! link MasonHighlightBlockBold MasonHeaderSecondary
highlight! link MasonHighlightBlockBoldSecondary MasonHeader
highlight MasonHighlightBlockSecondary guifg=#1a1b26 guibg=#7aa2f7
highlight MasonHighlightSecondary guifg=#7aa2f7
highlight! link MasonLink MasonHighlight
highlight! link MasonMuted Comment
highlight MasonMutedBlock guifg=#1a1b26 guibg=#565f89
highlight MasonMutedBlockBold gui=bold guifg=#1a1b26 guibg=#565f89
highlight! link vimTodo Todo
highlight! link vimBang vimOper
highlight! link vimCommand Statement
highlight! link vimCommandModifier vimCommand
highlight! link vimCommandModifierBang vimBang



highlight! link vimOption PreProc

highlight! link vimSetMod vimOption

highlight! link vimOptionVarName Identifier
highlight! link vimErrSetting vimError
highlight! link vimAutoEvent Type


highlight! link vimAutocmdMod Special

highlight! link vimGroup Type
highlight! link vimHLGroup vimGroup

highlight! link nvimHLGroup vimHLGroup
highlight! link vim9Null Constant
highlight! link vim9Boolean Boolean


highlight! link vimSubst1 vimSubst
highlight! link vimNumber Number
highlight! link vimAbb vimCommand
highlight! link vimAddress vimMark
highlight! link vimAutocmd vimCommand

highlight! link vimBehave vimCommand
highlight! link vimCall vimCommand
highlight! link vimCatch vimCommand
highlight! link vimConst vimCommand
highlight! link vimDoautocmd vimCommand
highlight! link vimDebuggreedy vimCommand
highlight! link vimDef vimCommand

highlight! link vimDelcommand vimCommand
highlight! link vimDelFunction vimCommand
highlight! link vimElse vimCommand
highlight! link vimEnddef vimCommand
highlight! link vimEndfunction vimCommand
highlight! link vimEndif vimCommand
highlight! link vimEval vimCommand



highlight! link vimExFilter vimCommand
highlight! link vimExMark vimCommand

highlight! link vimFor vimCommand
highlight! link vimFunction vimCommand

highlight! link vimGrep vimCommand
highlight! link vimGrepAdd vimCommand
highlight! link vimHelpgrep vimCommand
highlight! link vimHighlight vimCommand
highlight! link vimImport vimCommand
highlight! link vimLet vimCommand

highlight! link vimLockvar vimCommand
highlight! link vimMake vimCommand
highlight! link vimMap vimCommand
highlight! link vimMark Number
highlight! link vimMatch vimCommand
highlight! link vimNotFunc vimCommand
highlight! link vimNormal vimCommand
highlight! link vimProfdel vimCommand
highlight! link vimProfile vimCommand
highlight! link vimRedir vimCommand
highlight! link vimSet vimCommand
highlight! link vimSleep vimCommand
highlight! link vimSort vimCommand
highlight! link vimSyntax vimCommand
highlight! link vimSynColor vimCommand
highlight! link vimSynLink vimCommand
highlight! link vimThrow vimCommand
highlight! link vimUniq vimCommand
highlight! link vimUnlet vimCommand
highlight! link vimUnlockvar vimCommand
highlight! link vimUnmap vimMap
highlight! link vimUserCmd vimCommand
highlight! link vimVimgrep vimCommand
highlight! link vimVimgrepadd vimCommand
highlight! link vimMenu vimCommand

highlight! link vimLua vimCommand
highlight! link vimMzScheme vimCommand
highlight! link vimPerl vimCommand
highlight! link vimPython vimCommand
highlight! link vimPython3 vimCommand
highlight! link vimPythonX vimCommand
highlight! link vimRuby vimCommand
highlight! link vimTcl vimCommand
highlight! link vim9Abstract vimCommand
highlight! link vim9Class vimCommand
highlight! link vim9Const vimCommand
highlight! link vim9Enum vimCommand
highlight! link vim9Export vimCommand
highlight! link vim9Final vimCommand
highlight! link vim9For vimCommand
highlight! link vim9Interface vimCommand
highlight! link vim9Type vimCommand
highlight! link vim9Var vimCommand

highlight! link vimCount Number


highlight! link vim9Super Identifier
highlight! link vim9This Identifier
highlight! link vimVar Normal
highlight! link vimVarScope Identifier
highlight! link vimFBVar vimVar
highlight! link vimVimVar Identifier

highlight! link vimVimVarName Identifier
highlight! link vimOptionVar Identifier
highlight! link vimEnvvar PreProc
highlight! link vimLetRegister vimRegister
highlight! link vim9LhsVariable vimVar
highlight! link vimLetHeredoc vimString
highlight! link vimOper Operator

highlight! link vim9LhsRegister vimLetRegister


highlight! link vimString String

highlight! link vimInsert vimString
highlight! link vimBehaveError vimError
highlight! link vimBehaveBang vimBang
highlight! link vimBehaveModel vimBehave





highlight! link vimFTCmd vimCommand
highlight! link vimFTOption vimSynType
highlight! link vimFTError vimError
highlight! link vimImportAutoload Special


highlight! link vim9Comment Comment

highlight! link vimLineComment vimComment
highlight! link vimSpecFile Identifier
highlight! link vimSubst vimCommand
highlight! link vimRegister SpecialChar
highlight! link vimCmplxRepeat SpecialChar
highlight! link vimNotation Special
highlight! link vimCtrlChar SpecialChar
highlight! link vimContinue Special
highlight! link vimAugroupKey vimCommand

highlight! link vimAugroupError vimError
highlight! link vimComment Comment

highlight! link vimAugroupBang vimBang
highlight! link vim9LineComment vimComment
highlight! link vimContinueString vimString
highlight! link vimParenSep Delimiter
highlight! link vimSep Delimiter
highlight! link vimOperError Error
highlight! link vimOperContinue vimContinue
highlight! link vimOperContinueComment vimContinueComment
highlight! link vimLambdaOperator vimOper
highlight! link vimLambdaBrace Delimiter

highlight! link vimFunctionParam vimVar

highlight! link vim9LambdaOperatorComment vim9Comment
highlight! link vim9LambdaOperator vimOper
highlight! link vim9LambdaParen vimParenSep
highlight! link vimDefParam vimVar

highlight! link vimSearch vimString

highlight! link vim9Search vimString


highlight! link vimFunctionBang vimBang

highlight! link vimDefBang vimBang
highlight! link vimFunctionSID vimNotation
highlight! link vimFunctionScope vimVarScope

highlight! link vimFunctionError vimError


highlight! link vimFunctionComment vimComment

highlight! link vimDefComment vim9Comment
highlight! link vimFunctionMod Special
highlight! link vim9CommentError vimError

highlight! link vimCommentError vimError
highlight! link vimFunctionParamEquals vimOper

highlight! link vimDelfunctionBang vimBang

highlight! link vimType Type
highlight! link vimTypeAny vimType






highlight! link vim9MethodDefComment vimDefComment


highlight! link vim9ConstructorDefParam vimVar
highlight! link vim9MethodDef vimCommand

highlight! link vim9Extends Keyword
highlight! link vim9Implements Keyword


highlight! link vim9AbstractDef vimCommand




highlight! link vim9EnumNameComment vim9Comment
highlight! link vim9EnumImplements vim9Implements

highlight! link vimCommentString vimString


highlight! link vim9EnumValueListCommaComment vim9Comment


highlight! link vim9EnumImplementedInterfaceComment vim9Comment





highlight! link vim9TypeAliasError vimError
highlight! link vim9TypeEquals vimOper



highlight! link vimKeymapTailComment vimComment
highlight! link vim9CommentTitle PreProc
highlight! link vimCommentTitle PreProc
highlight! link vimKeymapLineComment vimComment
highlight! link vimSpecFileMod vimSpecFile





highlight! link vimUserCmdAttr Special
highlight! link vimUserCmdAttrError Error
highlight! link vimUserCmdAttrKey vimUserCmdAttr
highlight! link vimUserCmdAttrAddr vimSpecial
highlight! link vimUserCmdAttrComplete vimSpecial
highlight! link vimUserCmdError Error
highlight! link vimUserCmdAttrNargs vimSpecial
highlight! link vimUserCmdAttrRange vimSpecial
highlight! link vimUserCmdAttrCompleteFunc vimVar



highlight! link vimDelcommandAttr vimUserCmdAttr

highlight! link vimPatSepErr vimError
highlight! link vimPatSep SpecialChar
highlight! link vimPatSepZ vimPatSep
highlight! link vimPatSepZone vimString
highlight! link vimPatSepR vimPatSep

highlight! link vimNotPatSep vimString
highlight! link vimEscape Special
highlight! link vimStringEnd vimString
highlight! link vimQuoteEscape vimEscape

highlight! link vimStringInterpolationBrace vimEscape
highlight! link vimSubstTwoBS vimString
highlight! link vimSubstSubstr SpecialChar


highlight! link vimSubstFlags Special
highlight! link vimSubstCount Number
highlight! link vimSubstFlagErr vimError
highlight! link vimSubstDelim Delimiter


highlight! link vimCollClassErr vimError

highlight! link vimMarkArgError vimError
highlight! link vimMarkNumber vimNumber
highlight! link vimPlainMark vimMark

highlight! link vimSetBang vimBang

highlight! link vimSetComment vimComment




highlight! link vimSetAll vimOption
highlight! link vimSetTermcap vimOption
highlight! link vimSetSep vimSep

highlight! link vimLetVar vimVar

highlight! link vimUnletBang vimBang

highlight! link vimLetHeredocStart Special
highlight! link vimLetHeredocStop Special
highlight! link vim9Variable vimVar


highlight! link vim9VariableType vimType
highlight! link vim9VariableTypeAny vimType


highlight! link vimLockvarBang vimBang
highlight! link vimLockvarDepth vimNumber

highlight! link vim9ForInComment vim9Comment

highlight! link vimForInContinue vimContinue
highlight! link vimForInContinueComment vimContinueComment
highlight! link vimMapMod vimBracket

highlight! link vimWildcardQuestion vimWildcard
highlight! link vimWildcardStar vimWildcard
highlight! link vimWildcardBraceComma vimWildcard
highlight! link vimWildcard Special
highlight! link vimWildcardEscape vimWildcard

highlight! link vimWildcardBracket vimWildcard

highlight! link vimWildcardInterval vimWildcard
highlight! link vimWildcardBracketStart vimWildcard
highlight! link vimWildcardBracketHyphen vimWildcard
highlight! link vimWildcardBracketEnd vimWildcard
highlight! link vimWildcardBracketCharacter Normal
highlight! link vimWildcardBracketRightBracket vimWildcardBracketCharacter
highlight! link vimWildcardBracketEscape vimWildcard
highlight! link vimWildcardBracketCharacterClass vimWildcard
highlight! link vimWildcardBracketEquivalenceClass vimWildcard
highlight! link vimWildcardBracketCollatingSymbol vimWildcard
highlight! link vimWildcardBracketCaret vimWildcard
highlight! link nvimAutoEvent vimAutoEvent
highlight! link vimAutoEventGlob Type

highlight! link vimAutocmdBang vimBang
highlight! link vimAutocmdPatternSep vimSep
highlight! link vimAutocmdPatternEscape Special

highlight! link vimAutocmdBufferPattern Special

highlight! link vimDoautocmdMod Special
highlight! link vimEcho vimCommand
highlight! link vimEchohlNone vimGroup
highlight! link vimEchohl vimCommand
highlight! link vimExFilterBang vimBang

highlight! link vimGrepBang vimBang


highlight! link vimMakeBang vimBang




highlight! link vimVimgrepBang vimBang


highlight! link vimVimgrepFlags Special


highlight! link vimMapBang vimBang
highlight! link vimMapLeader vimBracket


highlight! link vimMapModKey vimFunctionSID
highlight! link vimMapModErr vimError
highlight! link vimMapLeaderKey vimNotation
highlight! link vimMenuBang vimBang
highlight! link vimMenuMod vimMapMod
highlight! link vimMenuName PreProc
highlight! link vimMenuPriority Number
highlight! link vimMenuStatus Special


highlight! link vimMenuNotation vimNotation
highlight! link vimMenuClear Special

highlight! link vimMenutranslateComment vimComment
highlight! link vimBracket Delimiter

highlight! link vimCompilerSet vimCommand
highlight! link vimSynMenuPath vimMenuName
highlight! link vimSynMenu vimCommand





highlight! link vimElseIfErr Error
highlight! link vimBufnrWarn vimWarn
highlight! link vimMatchGroup vimGroup
highlight! link vimMatchNone vimGroup


highlight! link vimProfileArg vimSpecial
highlight! link vimProfileBang vimBang

highlight! link vimProfdelArg vimSpecial
highlight! link vimRedirBang vimBang
highlight! link vimRedirFileOperator vimOper
highlight! link vimRedirVariableOperator vimOper
highlight! link vimRedirRegister vimRegister
highlight! link vimRedirEnd Special

highlight! link vimRedirRegisterOperator vimOper
highlight! link vimSleepBang vimBang
highlight! link vimSleepArg Constant
highlight! link vimSortBang vimBang

highlight! link vimSortOptionsError Error
highlight! link vimSortOptions Special
highlight! link vimUniqBang vimBang


highlight! link vimUniqOptions Special
highlight! link vimGroupSpecial Special

highlight! link vimSynError vimError
highlight! link vimSynContains vimSynOption
highlight! link vimSynKeyContainedin vimSynContains
highlight! link vimSynNextgroup vimSynOption
highlight! link vimSynCcharValue Character
highlight! link vimSynCchar vimSynOption
highlight! link vimSynType vimSpecial
highlight! link vimSynCase Type
highlight! link vimSynCaseError vimError

highlight! link vimGroupName Normal
highlight! link vimGroupAdd vimSynOption
highlight! link vimGroupRem vimSynOption
highlight! link vimSynConceal Type
highlight! link vimSynConcealError vimError
highlight! link vimSynFoldlevel Type
highlight! link vimSynFoldlevelError vimError
highlight! link vimSynIskeyword Type
highlight! link vimSynIskeywordSep Delimiter
highlight! link vimSynKeyOpt vimSynOption

highlight! link vimSynMtchOpt vimSynOption
highlight! link vimSynRegPat vimString
highlight! link vimMtchComment vimComment

highlight! link vimSynPatRange vimString
highlight! link vimSynNotPatRange vimSynRegPat
highlight! link vimSynRegOpt vimSynOption
highlight! link vimSynReg Type
highlight! link vimSynMtchGrp vimSynOption


highlight! link vimSynSpell Type
highlight! link vimSynSpellError vimError
highlight! link vimSyncClear Type
highlight! link vimSyncMatch Type
highlight! link vimSyncError vimError
highlight! link vimSyncRegion Type

highlight! link vimSyncLines Type
highlight! link vimSyncLinebreak Type
highlight! link vimSyncLinecont Type
highlight! link vimSyncFromstart Type
highlight! link vimSyncCcomment Type
highlight! link vimSyncGroupName vimGroupName
highlight! link vimSyncKey Type
highlight! link vimSyncGroup vimGroupName
highlight! link vimSyncNone Type

highlight! link vimHiClear Type
highlight! link vimHiCtermError vimError
highlight! link vimHiBang vimBang
highlight! link vimHiGroup vimGroupName
highlight! link vimHiNone vimGroup
highlight! link vimHiAttrib PreProc
highlight! link vimFgBgAttrib vimHiAttrib
highlight! link vimHiAttribList vimError
highlight! link vimHiCtermColor Constant


highlight! link vimHiGuiRgb vimNumber
highlight! link vimHiBlend vimHiTerm
highlight! link vimHiTerm Type
highlight! link vimHiCTerm vimHiTerm
highlight! link vimHiStartStop vimHiTerm
highlight! link vimHiCtermFgBg vimHiTerm
highlight! link vimHiCtermul vimHiTerm
highlight! link vimHiCtermfont vimHiTerm
highlight! link vimHiGui vimHiTerm
highlight! link vimHiGuiFont vimHiTerm
highlight! link vimHiGuiFgBg vimHiTerm
highlight! link vimHiKeyError vimError

highlight! link vimHiNmbr Number
highlight! link luaMetaMethod Function
highlight! link luaParenError Error

highlight! link luaError Error
highlight! link luaFunction Function

highlight! link luaCondElse Conditional

highlight! link luaCond Conditional


highlight! link luaStatement Statement

highlight! link luaRepeat Repeat


highlight! link luaFor Repeat
highlight! link luaLabel Label
highlight! link luaOperator Operator
highlight! link luaSymbolOperator luaOperator
highlight! link luaTodo Todo
highlight! link luaComment Comment

highlight! link luaCommentDelimiter luaComment
highlight! link luaConstant Constant
highlight! link luaSpecial SpecialChar
highlight! link luaString2 String
highlight! link luaStringDelimiter luaString
highlight! link luaString String
highlight! link luaNumber Number
highlight! link luaTable Structure

highlight! link luaFunc Identifier


highlight! link vimScriptHeredocStart vimLetHeredocStart
highlight! link vimScriptHeredocStop vimLetHeredocStop














highlight! link vimFuncName Function
highlight! link vimFunc vimError
highlight! link vimUserFunc Normal
highlight! link vim9MethodName vimFuncName

highlight! link vim9Func vimError


highlight! link vimShebangError vimError
highlight! link vimShebang PreProc
highlight! link vimContinueComment vimComment
highlight! link vim9ContinueComment vimContinueComment
highlight! link vimSearchDelim Delimiter
highlight! link vim9SearchDelim Delimiter
highlight! link vim9Vim9ScriptArg Special

highlight! link vimError Error
highlight! link vimSynIskeywordError vimError
highlight! link vimWarn WarningMsg
highlight! link vimCondHL vimCommand
highlight! link vimFuncEcho vimCommand
highlight! link vimSynOption Special
highlight! link vimImportAs vimImport
highlight! link vim9KeymapLineComment vimKeymapLineComment
highlight! link vimMakeadd vimCommand
highlight! link vimNonText NonText
highlight! link vimPattern Type
highlight! link vimSpecial Type
highlight! link vimScriptDelim Comment
highlight! link vimStringCont vimString
highlight! link vimUserCmdKey vimCommand
highlight! link vim9EnumNameContinue vimContinue
highlight! link vim9EnumNameContinueComment vim9Comment
highlight! link vim9MethodNameError vimFunctionError
highlight! link vim9Public vimCommand
highlight! link vim9Static vimCommand
highlight! link vim9Vim9Script vimCommand

