local M = {}

function M.setup(p)
    local hi = function(group, opts)
        vim.api.nvim_set_hl(0, group, opts)
    end

    -- Terminal colors (matching VSCode theme terminal.ansi* values)
    vim.g.terminal_color_0  = p.bg_1      -- black
    vim.g.terminal_color_1  = p.red_dim   -- red
    vim.g.terminal_color_2  = p.green_dim -- green
    vim.g.terminal_color_3  = p.yellow_dim-- yellow
    vim.g.terminal_color_4  = p.blue_dim  -- blue
    vim.g.terminal_color_5  = p.magenta_dim -- magenta
    vim.g.terminal_color_6  = p.cyan_dim  -- cyan
    vim.g.terminal_color_7  = p.bg_4      -- white
    vim.g.terminal_color_8  = p.bg_2      -- bright black
    vim.g.terminal_color_9  = p.red       -- bright red
    vim.g.terminal_color_10 = p.green     -- bright green
    vim.g.terminal_color_11 = p.yellow    -- bright yellow
    vim.g.terminal_color_12 = p.blue      -- bright blue
    vim.g.terminal_color_13 = p.magenta   -- bright magenta
    vim.g.terminal_color_14 = p.cyan      -- bright cyan
    vim.g.terminal_color_15 = p.tx        -- bright white

    -- =========================================================
    -- Editor base
    -- =========================================================
    hi("Normal",          { fg = p.tx,    bg = p.bg })
    hi("NormalNC",        { fg = p.tx,    bg = p.bg })
    hi("NormalFloat",     { fg = p.tx,    bg = p.bg_2 })
    hi("FloatBorder",     { fg = p.bg_3,  bg = p.bg_2 })
    hi("FloatTitle",      { fg = p.tx,    bg = p.bg_2, bold = true })

    hi("Cursor",          { fg = p.bg,    bg = p.tx })
    hi("CursorIM",        { fg = p.bg,    bg = p.tx })
    hi("CursorLine",      { bg = p.bg_1 })
    hi("CursorColumn",    { bg = p.bg_1 })
    hi("CursorLineNr",    { fg = p.tx,    bg = p.bg_1, bold = true })
    hi("LineNr",          { fg = p.ui })
    hi("LineNrAbove",     { fg = p.ui })
    hi("LineNrBelow",     { fg = p.ui })

    hi("SignColumn",      { fg = p.ui,    bg = p.bg })
    hi("ColorColumn",     { bg = p.bg_1 })
    hi("Folded",          { fg = p.ui_2,  bg = p.bg_1, italic = true })
    hi("FoldColumn",      { fg = p.ui,    bg = p.bg })
    hi("Conceal",         { fg = p.ui })

    hi("VertSplit",       { fg = p.bg_2,  bg = p.bg })
    hi("WinSeparator",    { fg = p.bg_2,  bg = p.bg })
    hi("EndOfBuffer",     { fg = p.bg_1 })
    hi("NonText",         { fg = p.bg_3 })
    hi("Whitespace",      { fg = p.bg_3 })
    hi("SpecialKey",      { fg = p.bg_3 })

    -- Search / selection
    hi("Search",          { fg = p.bg,    bg = p.yellow })
    hi("IncSearch",       { fg = p.bg,    bg = p.orange })
    hi("CurSearch",       { fg = p.bg,    bg = p.orange })
    hi("Substitute",      { fg = p.bg,    bg = p.red })
    hi("Visual",          { bg = p.bg_3 })
    hi("VisualNOS",       { bg = p.bg_3 })
    hi("MatchParen",      { fg = p.tx,    underline = true, bold = true })

    -- Statusline
    hi("StatusLine",      { fg = p.tx,    bg = p.bg_2 })
    hi("StatusLineNC",    { fg = p.ui_2,  bg = p.bg_2 })
    hi("StatusLineTerm",  { fg = p.tx,    bg = p.bg_2 })
    hi("StatusLineTermNC",{ fg = p.ui_2,  bg = p.bg_2 })

    -- Tabline
    hi("TabLine",         { fg = p.ui_2,  bg = p.bg_1 })
    hi("TabLineSel",      { fg = p.tx,    bg = p.bg })
    hi("TabLineFill",     { fg = p.ui,    bg = p.bg_2 })

    -- Popup menu
    hi("Pmenu",           { fg = p.tx,    bg = p.bg_1 })
    hi("PmenuSel",        { fg = p.tx,    bg = p.bg_4 })
    hi("PmenuSbar",       { bg = p.bg_2 })
    hi("PmenuThumb",      { bg = p.ui })
    hi("PmenuKind",       { fg = p.ui_2,  bg = p.bg_1 })
    hi("PmenuKindSel",    { fg = p.ui_2,  bg = p.bg_4 })
    hi("PmenuExtra",      { fg = p.ui,    bg = p.bg_1 })
    hi("PmenuExtraSel",   { fg = p.ui,    bg = p.bg_4 })

    -- Messages
    hi("ErrorMsg",        { fg = p.red })
    hi("WarningMsg",      { fg = p.yellow })
    hi("ModeMsg",         { fg = p.tx_2,  bold = true })
    hi("MoreMsg",         { fg = p.green })
    hi("Question",        { fg = p.blue })
    hi("Title",           { fg = p.tx,    bold = true })

    -- Spell
    hi("SpellBad",        { sp = p.red,     undercurl = true })
    hi("SpellCap",        { sp = p.yellow,  undercurl = true })
    hi("SpellLocal",      { sp = p.cyan,    undercurl = true })
    hi("SpellRare",       { sp = p.purple,  undercurl = true })

    -- Diff
    hi("DiffAdd",         { fg = p.green,   bg = p.bg_1 })
    hi("DiffChange",      { fg = p.yellow,  bg = p.bg_1 })
    hi("DiffDelete",      { fg = p.red,     bg = p.bg_1 })
    hi("DiffText",        { fg = p.yellow,  bg = p.bg_2, bold = true })
    hi("Added",           { fg = p.green })
    hi("Changed",         { fg = p.yellow })
    hi("Removed",         { fg = p.red })

    -- Diagnostics
    hi("DiagnosticError",            { fg = p.red })
    hi("DiagnosticWarn",             { fg = p.yellow })
    hi("DiagnosticInfo",             { fg = p.blue })
    hi("DiagnosticHint",             { fg = p.cyan })
    hi("DiagnosticOk",               { fg = p.green })
    hi("DiagnosticDeprecated",       { sp = p.ui_2, strikethrough = true })
    hi("DiagnosticUnnecessary",      { fg = p.ui_2, italic = true })
    hi("DiagnosticUnderlineError",   { sp = p.red,    undercurl = true })
    hi("DiagnosticUnderlineWarn",    { sp = p.yellow, undercurl = true })
    hi("DiagnosticUnderlineInfo",    { sp = p.blue,   undercurl = true })
    hi("DiagnosticUnderlineHint",    { sp = p.cyan,   undercurl = true })
    hi("DiagnosticVirtualTextError", { fg = p.red,    bg = p.bg_1 })
    hi("DiagnosticVirtualTextWarn",  { fg = p.yellow, bg = p.bg_1 })
    hi("DiagnosticVirtualTextInfo",  { fg = p.blue,   bg = p.bg_1 })
    hi("DiagnosticVirtualTextHint",  { fg = p.cyan,   bg = p.bg_1 })
    hi("DiagnosticSignError",        { fg = p.red,    bg = p.bg })
    hi("DiagnosticSignWarn",         { fg = p.yellow, bg = p.bg })
    hi("DiagnosticSignInfo",         { fg = p.blue,   bg = p.bg })
    hi("DiagnosticSignHint",         { fg = p.cyan,   bg = p.bg })

    -- QuickFix / Location list
    hi("QuickFixLine",    { bg = p.bg_2, bold = true })
    hi("qfLineNr",        { fg = p.ui })
    hi("qfFileName",      { fg = p.blue })

    -- =========================================================
    -- Syntax - Traditional vim highlight groups
    -- =========================================================
    hi("Comment",        { fg = p.tx_3,   italic = true })

    hi("Constant",       { fg = p.yellow })
    hi("String",         { fg = p.cyan })
    hi("Character",      { fg = p.yellow })
    hi("Number",         { fg = p.purple })
    hi("Boolean",        { fg = p.yellow })
    hi("Float",          { fg = p.purple })

    hi("Identifier",     { fg = p.blue })
    hi("Function",       { fg = p.orange })

    hi("Statement",      { fg = p.green })
    hi("Conditional",    { fg = p.green })
    hi("Repeat",         { fg = p.green })
    hi("Label",          { fg = p.green })
    hi("Operator",       { fg = p.ui_2 })
    hi("Keyword",        { fg = p.green })
    hi("Exception",      { fg = p.green })

    hi("PreProc",        { fg = p.green })
    hi("Include",        { fg = p.green })
    hi("Define",         { fg = p.green })
    hi("Macro",          { fg = p.green })
    hi("PreCondit",      { fg = p.green })

    hi("Type",           { fg = p.green })
    hi("StorageClass",   { fg = p.green })
    hi("Structure",      { fg = p.orange })
    hi("Typedef",        { fg = p.green })

    hi("Special",        { fg = p.yellow })
    hi("SpecialChar",    { fg = p.yellow })
    hi("Tag",            { fg = p.orange })
    hi("Delimiter",      { fg = p.ui_2 })
    hi("SpecialComment", { fg = p.tx_3,   italic = true })
    hi("Debug",          { fg = p.red })

    hi("Underlined",     { underline = true })
    hi("Ignore",         { fg = p.ui })
    hi("Error",          { fg = p.red })
    hi("Todo",           { fg = p.yellow,  bold = true })

    -- =========================================================
    -- Tree-sitter highlights
    -- =========================================================
    hi("@comment",               { link = "Comment" })
    hi("@comment.documentation", { fg = p.tx_3,    italic = true })
    hi("@comment.todo",          { fg = p.yellow,  bold = true })
    hi("@comment.error",         { fg = p.red,     bold = true })
    hi("@comment.warning",       { fg = p.yellow,  bold = true })
    hi("@comment.note",          { fg = p.blue,    bold = true })

    hi("@keyword",               { fg = p.green })
    hi("@keyword.function",      { fg = p.green })
    hi("@keyword.operator",      { fg = p.ui_2 })
    hi("@keyword.return",        { fg = p.green })
    hi("@keyword.import",        { fg = p.green })
    hi("@keyword.modifier",      { fg = p.green })
    hi("@keyword.repeat",        { fg = p.green })
    hi("@keyword.conditional",   { fg = p.green })
    hi("@keyword.exception",     { fg = p.green })
    hi("@keyword.directive",     { fg = p.green })
    hi("@keyword.coroutine",     { fg = p.green })

    hi("@variable",              { fg = p.blue })
    hi("@variable.builtin",      { fg = p.blue,    italic = true })
    hi("@variable.parameter",    { fg = p.blue })
    hi("@variable.parameter.builtin", { fg = p.blue, italic = true })
    hi("@variable.member",       { fg = p.tx })

    hi("@constant",              { fg = p.yellow })
    hi("@constant.builtin",      { fg = p.yellow })
    hi("@constant.macro",        { fg = p.yellow })

    hi("@string",                { fg = p.cyan })
    hi("@string.regex",          { fg = p.cyan })
    hi("@string.escape",         { fg = p.yellow })
    hi("@string.special",        { fg = p.yellow })
    hi("@string.special.symbol", { fg = p.yellow })
    hi("@string.special.url",    { fg = p.cyan,    underline = true })
    hi("@string.special.path",   { fg = p.cyan })
    hi("@string.documentation",  { fg = p.cyan })

    hi("@number",                { fg = p.purple })
    hi("@number.float",          { fg = p.purple })
    hi("@boolean",               { fg = p.yellow })
    hi("@character",             { fg = p.yellow })
    hi("@character.special",     { fg = p.yellow })

    hi("@function",              { fg = p.orange })
    hi("@function.call",         { fg = p.orange })
    hi("@function.builtin",      { fg = p.orange })
    hi("@function.macro",        { fg = p.orange })
    hi("@function.method",       { fg = p.orange })
    hi("@function.method.call",  { fg = p.orange })

    hi("@constructor",           { fg = p.orange })

    hi("@type",                  { fg = p.green })
    hi("@type.builtin",          { fg = p.green })
    hi("@type.definition",       { fg = p.green })
    hi("@type.qualifier",        { fg = p.green })

    hi("@attribute",             { fg = p.orange })
    hi("@attribute.builtin",     { fg = p.orange })

    hi("@property",              { fg = p.tx })

    hi("@operator",              { fg = p.ui_2 })
    hi("@punctuation",           { fg = p.ui_2 })
    hi("@punctuation.bracket",   { fg = p.ui_2 })
    hi("@punctuation.delimiter", { fg = p.ui_2 })
    hi("@punctuation.special",   { fg = p.yellow })

    hi("@tag",                   { fg = p.orange })
    hi("@tag.builtin",           { fg = p.orange })
    hi("@tag.attribute",         { fg = p.orange })
    hi("@tag.delimiter",         { fg = p.ui_2 })

    hi("@namespace",             { fg = p.magenta })
    hi("@module",                { fg = p.magenta })
    hi("@module.builtin",        { fg = p.magenta })

    hi("@label",                 { fg = p.green })

    -- Markup (markdown, rst, etc.)
    hi("@markup.heading",        { fg = p.tx,      bold = true })
    hi("@markup.heading.1",      { fg = p.tx,      bold = true })
    hi("@markup.heading.2",      { fg = p.tx,      bold = true })
    hi("@markup.heading.3",      { fg = p.tx,      bold = true })
    hi("@markup.heading.4",      { fg = p.tx_2,    bold = true })
    hi("@markup.heading.5",      { fg = p.tx_2,    bold = true })
    hi("@markup.heading.6",      { fg = p.tx_2 })
    hi("@markup.italic",         { italic = true })
    hi("@markup.bold",           { bold = true })
    hi("@markup.strikethrough",  { strikethrough = true })
    hi("@markup.underline",      { underline = true })
    hi("@markup.quote",          { fg = p.tx_2,    italic = true })
    hi("@markup.math",           { fg = p.yellow })
    hi("@markup.environment",    { fg = p.magenta })
    hi("@markup.link",           { fg = p.blue,    underline = true })
    hi("@markup.link.label",     { fg = p.blue })
    hi("@markup.link.url",       { fg = p.cyan,    underline = true })
    hi("@markup.raw",            { fg = p.cyan })
    hi("@markup.raw.block",      { fg = p.cyan })
    hi("@markup.list",           { fg = p.orange })
    hi("@markup.list.checked",   { fg = p.green })
    hi("@markup.list.unchecked", { fg = p.ui_2 })

    hi("@diff.plus",             { fg = p.green })
    hi("@diff.minus",            { fg = p.red })
    hi("@diff.delta",            { fg = p.yellow })

    -- =========================================================
    -- LSP semantic tokens
    -- =========================================================
    hi("@lsp.type.class",          { fg = p.orange })
    hi("@lsp.type.comment",        { fg = p.tx_3,   italic = true })
    hi("@lsp.type.decorator",      { fg = p.yellow })
    hi("@lsp.type.enum",           { fg = p.orange })
    hi("@lsp.type.enumMember",     { fg = p.yellow })
    hi("@lsp.type.event",          { fg = p.red })
    hi("@lsp.type.function",       { fg = p.orange })
    hi("@lsp.type.interface",      { fg = p.orange })
    hi("@lsp.type.keyword",        { fg = p.green })
    hi("@lsp.type.macro",          { fg = p.yellow })
    hi("@lsp.type.method",         { fg = p.orange })
    hi("@lsp.type.modifier",       { fg = p.green })
    hi("@lsp.type.namespace",      { fg = p.magenta })
    hi("@lsp.type.number",         { fg = p.purple })
    hi("@lsp.type.operator",       { fg = p.ui_2 })
    hi("@lsp.type.parameter",      { fg = p.blue })
    hi("@lsp.type.property",       { fg = p.tx })
    hi("@lsp.type.regexp",         { fg = p.cyan })
    hi("@lsp.type.string",         { fg = p.cyan })
    hi("@lsp.type.struct",         { fg = p.orange })
    hi("@lsp.type.type",           { fg = p.green })
    hi("@lsp.type.typeParameter",  { fg = p.green })
    hi("@lsp.type.variable",       { fg = p.blue })
    hi("@lsp.mod.deprecated",      { strikethrough = true })
    hi("@lsp.mod.readonly",        { fg = p.yellow })
    hi("@lsp.mod.static",          { italic = true })

    -- =========================================================
    -- Plugin highlights
    -- =========================================================

    -- Gitsigns
    hi("GitSignsAdd",             { fg = p.green,   bg = p.bg })
    hi("GitSignsChange",          { fg = p.yellow,  bg = p.bg })
    hi("GitSignsDelete",          { fg = p.red,     bg = p.bg })
    hi("GitSignsAddNr",           { fg = p.green })
    hi("GitSignsChangeNr",        { fg = p.yellow })
    hi("GitSignsDeleteNr",        { fg = p.red })
    hi("GitSignsAddLn",           { bg = p.bg_1 })
    hi("GitSignsChangeLn",        { bg = p.bg_1 })
    hi("GitSignsCurrentLineBlame",{ fg = p.ui })

    -- Telescope
    hi("TelescopeNormal",         { fg = p.tx,     bg = p.bg_1 })
    hi("TelescopeBorder",         { fg = p.bg_3,   bg = p.bg_1 })
    hi("TelescopePromptNormal",   { fg = p.tx,     bg = p.bg_2 })
    hi("TelescopePromptBorder",   { fg = p.bg_3,   bg = p.bg_2 })
    hi("TelescopePromptTitle",    { fg = p.orange, bold = true })
    hi("TelescopePreviewTitle",   { fg = p.green,  bold = true })
    hi("TelescopeResultsTitle",   { fg = p.blue,   bold = true })
    hi("TelescopeMatching",       { fg = p.orange, bold = true })
    hi("TelescopeSelection",      { fg = p.tx,     bg = p.bg_3 })
    hi("TelescopeSelectionCaret", { fg = p.orange, bg = p.bg_3 })
    hi("TelescopeMultiSelection", { fg = p.yellow, bg = p.bg_3 })

    -- nvim-tree
    hi("NvimTreeNormal",           { fg = p.tx,     bg = p.bg_1 })
    hi("NvimTreeNormalNC",         { fg = p.tx,     bg = p.bg_1 })
    hi("NvimTreeFolderIcon",       { fg = p.blue })
    hi("NvimTreeFolderName",       { fg = p.tx })
    hi("NvimTreeOpenedFolderName", { fg = p.tx,     bold = true })
    hi("NvimTreeRootFolder",       { fg = p.orange, bold = true })
    hi("NvimTreeGitDirty",         { fg = p.yellow })
    hi("NvimTreeGitNew",           { fg = p.green })
    hi("NvimTreeGitDeleted",       { fg = p.red })
    hi("NvimTreeGitIgnored",       { fg = p.ui })
    hi("NvimTreeSymlink",          { fg = p.cyan })
    hi("NvimTreeExecFile",         { fg = p.green })
    hi("NvimTreeWinSeparator",     { fg = p.bg_2,   bg = p.bg_1 })
    hi("NvimTreeIndentMarker",     { fg = p.bg_3 })
    hi("NvimTreeSpecialFile",      { fg = p.yellow })

    -- Which-key
    hi("WhichKey",          { fg = p.orange })
    hi("WhichKeyGroup",     { fg = p.blue })
    hi("WhichKeyDesc",      { fg = p.tx })
    hi("WhichKeyBorder",    { fg = p.bg_3 })
    hi("WhichKeySeparator", { fg = p.ui_2 })
    hi("WhichKeyFloat",     { bg = p.bg_1 })
    hi("WhichKeyValue",     { fg = p.ui_2 })

    -- Indent-blankline
    hi("IblIndent",         { fg = p.bg_2 })
    hi("IblScope",          { fg = p.bg_3 })
    hi("IndentBlanklineChar",         { fg = p.bg_2 })
    hi("IndentBlanklineContextChar",  { fg = p.bg_3 })

    -- Flash.nvim
    hi("FlashBackdrop",     { fg = p.ui })
    hi("FlashLabel",        { fg = p.bg,  bg = p.orange, bold = true })
    hi("FlashMatch",        { fg = p.bg,  bg = p.yellow })
    hi("FlashCurrent",      { fg = p.bg,  bg = p.red })

    -- nvim-cmp
    hi("CmpItemAbbr",            { fg = p.tx })
    hi("CmpItemAbbrMatch",       { fg = p.orange, bold = true })
    hi("CmpItemAbbrMatchFuzzy",  { fg = p.orange })
    hi("CmpItemAbbrDeprecated",  { fg = p.ui,  strikethrough = true })
    hi("CmpItemKind",            { fg = p.ui_2 })
    hi("CmpItemMenu",            { fg = p.ui })
    hi("CmpItemKindText",        { fg = p.tx })
    hi("CmpItemKindFunction",    { fg = p.orange })
    hi("CmpItemKindMethod",      { fg = p.orange })
    hi("CmpItemKindConstructor", { fg = p.orange })
    hi("CmpItemKindField",       { fg = p.tx })
    hi("CmpItemKindVariable",    { fg = p.blue })
    hi("CmpItemKindClass",       { fg = p.orange })
    hi("CmpItemKindInterface",   { fg = p.orange })
    hi("CmpItemKindModule",      { fg = p.magenta })
    hi("CmpItemKindProperty",    { fg = p.tx })
    hi("CmpItemKindUnit",        { fg = p.yellow })
    hi("CmpItemKindValue",       { fg = p.yellow })
    hi("CmpItemKindEnum",        { fg = p.orange })
    hi("CmpItemKindKeyword",     { fg = p.green })
    hi("CmpItemKindSnippet",     { fg = p.yellow })
    hi("CmpItemKindColor",       { fg = p.cyan })
    hi("CmpItemKindFile",        { fg = p.tx })
    hi("CmpItemKindFolder",      { fg = p.blue })
    hi("CmpItemKindReference",   { fg = p.magenta })
    hi("CmpItemKindEvent",       { fg = p.red })
    hi("CmpItemKindOperator",    { fg = p.ui_2 })
    hi("CmpItemKindTypeParameter", { fg = p.green })

    -- blink.cmp
    hi("BlinkCmpMenu",           { fg = p.tx,     bg = p.bg_1 })
    hi("BlinkCmpMenuBorder",     { fg = p.bg_3,   bg = p.bg_1 })
    hi("BlinkCmpMenuSelection",  { fg = p.tx,     bg = p.bg_4 })
    hi("BlinkCmpLabel",          { fg = p.tx })
    hi("BlinkCmpLabelMatch",     { fg = p.orange, bold = true })
    hi("BlinkCmpLabelDeprecated",{ fg = p.ui,  strikethrough = true })
    hi("BlinkCmpKind",           { fg = p.ui_2 })
    hi("BlinkCmpKindFunction",   { fg = p.orange })
    hi("BlinkCmpKindMethod",     { fg = p.orange })
    hi("BlinkCmpKindVariable",   { fg = p.blue })
    hi("BlinkCmpKindKeyword",    { fg = p.green })
    hi("BlinkCmpKindType",       { fg = p.green })
    hi("BlinkCmpKindModule",     { fg = p.magenta })
    hi("BlinkCmpDoc",            { fg = p.tx,     bg = p.bg_1 })
    hi("BlinkCmpDocBorder",      { fg = p.bg_3,   bg = p.bg_1 })
    hi("BlinkCmpDocSeparator",   { fg = p.bg_3,   bg = p.bg_1 })
    hi("BlinkCmpScrollBarThumb", { bg = p.ui })
    hi("BlinkCmpScrollBarGutter",{ bg = p.bg_2 })
    hi("BlinkCmpSignatureHelp",  { fg = p.tx,     bg = p.bg_1 })
    hi("BlinkCmpSignatureHelpBorder", { fg = p.bg_3, bg = p.bg_1 })
    hi("BlinkCmpSignatureHelpActiveParameter", { fg = p.orange, underline = true })

    -- mini.nvim
    hi("MiniStatuslineModeNormal",   { fg = p.bg,  bg = p.tx_2,   bold = true })
    hi("MiniStatuslineModeInsert",   { fg = p.bg,  bg = p.green,  bold = true })
    hi("MiniStatuslineModeVisual",   { fg = p.bg,  bg = p.blue,   bold = true })
    hi("MiniStatuslineModeReplace",  { fg = p.bg,  bg = p.red,    bold = true })
    hi("MiniStatuslineModeCommand",  { fg = p.bg,  bg = p.yellow, bold = true })
    hi("MiniStatuslineModeOther",    { fg = p.bg,  bg = p.magenta,bold = true })
    hi("MiniStatuslineFilename",     { fg = p.tx,  bg = p.bg_2 })
    hi("MiniStatuslineFileinfo",     { fg = p.ui_2,bg = p.bg_2 })
    hi("MiniStatuslineDevinfo",      { fg = p.ui_2,bg = p.bg_2 })
    hi("MiniStatuslineInactive",     { fg = p.ui,  bg = p.bg_2 })
    hi("MiniTablineCurrent",         { fg = p.tx,  bg = p.bg,     bold = true })
    hi("MiniTablineVisible",         { fg = p.ui_2,bg = p.bg_1 })
    hi("MiniTablineHidden",          { fg = p.ui,  bg = p.bg_1 })
    hi("MiniTablineModifiedCurrent", { fg = p.yellow, bg = p.bg,  bold = true })
    hi("MiniTablineModifiedVisible", { fg = p.yellow, bg = p.bg_1 })
    hi("MiniTablineModifiedHidden",  { fg = p.yellow, bg = p.bg_1 })
    hi("MiniTablineFill",            { bg = p.bg_2 })
    hi("MiniIndentscopeSymbol",      { fg = p.bg_3 })
    hi("MiniHipatternsFixme",        { fg = p.bg,  bg = p.red,    bold = true })
    hi("MiniHipatternsTodo",         { fg = p.bg,  bg = p.yellow, bold = true })
    hi("MiniHipatternsNote",         { fg = p.bg,  bg = p.blue,   bold = true })
    hi("MiniHipatternsHack",         { fg = p.bg,  bg = p.orange, bold = true })
    hi("MiniPickBorder",             { fg = p.bg_3,bg = p.bg_1 })
    hi("MiniPickBorderBusy",         { fg = p.yellow, bg = p.bg_1 })
    hi("MiniPickBorderText",         { fg = p.orange, bg = p.bg_1, bold = true })
    hi("MiniPickNormal",             { fg = p.tx,  bg = p.bg_1 })
    hi("MiniPickMatchCurrent",       { fg = p.tx,  bg = p.bg_3 })
    hi("MiniPickMatchMarked",        { fg = p.yellow, bg = p.bg_3 })
    hi("MiniPickMatchRanges",        { fg = p.orange, bold = true })
    hi("MiniPickPrompt",             { fg = p.tx,  bg = p.bg_2 })

    -- Snacks.nvim
    hi("SnacksPickerBorder",      { fg = p.bg_3, bg = p.bg_1 })
    hi("SnacksPickerTitle",       { fg = p.orange, bold = true })
    hi("SnacksPickerMatch",       { fg = p.orange, bold = true })
    hi("SnacksPickerSelected",    { fg = p.yellow })
    hi("SnacksPickerDir",         { fg = p.ui_2 })
    hi("SnacksDashboardHeader",   { fg = p.orange })
    hi("SnacksDashboardFooter",   { fg = p.ui_2, italic = true })
    hi("SnacksDashboardTitle",    { fg = p.tx, bold = true })
    hi("SnacksDashboardKey",      { fg = p.orange })
    hi("SnacksDashboardDesc",     { fg = p.tx })
    hi("SnacksDashboardIcon",     { fg = p.ui_2 })
    hi("SnacksNotifierBorderError", { fg = p.red })
    hi("SnacksNotifierBorderWarn",  { fg = p.yellow })
    hi("SnacksNotifierBorderInfo",  { fg = p.blue })
    hi("SnacksNotifierBorderDebug", { fg = p.ui_2 })
    hi("SnacksNotifierTitleError",  { fg = p.red,    bold = true })
    hi("SnacksNotifierTitleWarn",   { fg = p.yellow, bold = true })
    hi("SnacksNotifierTitleInfo",   { fg = p.blue,   bold = true })
    hi("SnacksNotifierTitleDebug",  { fg = p.ui_2,   bold = true })

    -- Trouble.nvim
    hi("TroubleNormal",      { fg = p.tx,  bg = p.bg_1 })
    hi("TroubleText",        { fg = p.tx })
    hi("TroubleSource",      { fg = p.ui_2, italic = true })
    hi("TroubleCode",        { fg = p.ui_2 })
    hi("TroubleCount",       { fg = p.purple })
    hi("TroubleFoldIcon",    { fg = p.ui_2 })
    hi("TroubleLocation",    { fg = p.ui_2 })

    -- neo-tree
    hi("NeoTreeNormal",           { fg = p.tx,    bg = p.bg_1 })
    hi("NeoTreeNormalNC",         { fg = p.tx,    bg = p.bg_1 })
    hi("NeoTreeWinSeparator",     { fg = p.bg_2,  bg = p.bg_1 })
    hi("NeoTreeRootName",         { fg = p.orange, bold = true })
    hi("NeoTreeFileName",         { fg = p.tx })
    hi("NeoTreeDirectoryName",    { fg = p.tx })
    hi("NeoTreeDirectoryIcon",    { fg = p.blue })
    hi("NeoTreeDotfile",          { fg = p.ui_2 })
    hi("NeoTreeGitAdded",         { fg = p.green })
    hi("NeoTreeGitModified",      { fg = p.yellow })
    hi("NeoTreeGitDeleted",       { fg = p.red })
    hi("NeoTreeGitIgnored",       { fg = p.ui })
    hi("NeoTreeGitUnstaged",      { fg = p.orange })
    hi("NeoTreeGitUntracked",     { fg = p.green })
    hi("NeoTreeIndentMarker",     { fg = p.bg_3 })
    hi("NeoTreeSymbolicLinkTarget",{ fg = p.cyan })
    hi("NeoTreeFloatBorder",      { fg = p.bg_3, bg = p.bg_2 })
    hi("NeoTreeFloatTitle",       { fg = p.tx,   bg = p.bg_2, bold = true })
    hi("NeoTreeTitleBar",         { fg = p.bg,   bg = p.orange, bold = true })

    -- nvim-notify
    hi("NotifyERRORBorder",  { fg = p.red })
    hi("NotifyWARNBorder",   { fg = p.yellow })
    hi("NotifyINFOBorder",   { fg = p.blue })
    hi("NotifyDEBUGBorder",  { fg = p.ui_2 })
    hi("NotifyTRACEBorder",  { fg = p.ui })
    hi("NotifyERRORTitle",   { fg = p.red,    bold = true })
    hi("NotifyWARNTitle",    { fg = p.yellow, bold = true })
    hi("NotifyINFOTitle",    { fg = p.blue,   bold = true })
    hi("NotifyDEBUGTitle",   { fg = p.ui_2,   bold = true })
    hi("NotifyTRACETitle",   { fg = p.ui,     bold = true })
    hi("NotifyERRORIcon",    { fg = p.red })
    hi("NotifyWARNIcon",     { fg = p.yellow })
    hi("NotifyINFOIcon",     { fg = p.blue })
    hi("NotifyDEBUGIcon",    { fg = p.ui_2 })
    hi("NotifyTRACEIcon",    { fg = p.ui })

    -- LSP hover / signature
    hi("LspSignatureActiveParameter", { fg = p.orange, underline = true })
    hi("LspReferenceText",  { bg = p.bg_3 })
    hi("LspReferenceRead",  { bg = p.bg_3 })
    hi("LspReferenceWrite", { bg = p.bg_3 })
    hi("LspCodeLens",       { fg = p.ui,  italic = true })
    hi("LspInlayHint",      { fg = p.ui,  bg = p.bg_1, italic = true })

    -- Navic (breadcrumbs)
    hi("NavicIconsFile",       { fg = p.tx })
    hi("NavicIconsModule",     { fg = p.magenta })
    hi("NavicIconsNamespace",  { fg = p.magenta })
    hi("NavicIconsPackage",    { fg = p.magenta })
    hi("NavicIconsClass",      { fg = p.orange })
    hi("NavicIconsMethod",     { fg = p.orange })
    hi("NavicIconsProperty",   { fg = p.tx })
    hi("NavicIconsField",      { fg = p.tx })
    hi("NavicIconsConstructor",{ fg = p.orange })
    hi("NavicIconsEnum",       { fg = p.orange })
    hi("NavicIconsInterface",  { fg = p.orange })
    hi("NavicIconsFunction",   { fg = p.orange })
    hi("NavicIconsVariable",   { fg = p.blue })
    hi("NavicIconsConstant",   { fg = p.yellow })
    hi("NavicIconsString",     { fg = p.cyan })
    hi("NavicIconsNumber",     { fg = p.purple })
    hi("NavicIconsBoolean",    { fg = p.yellow })
    hi("NavicIconsArray",      { fg = p.yellow })
    hi("NavicIconsObject",     { fg = p.yellow })
    hi("NavicIconsKey",        { fg = p.green })
    hi("NavicIconsKeyword",    { fg = p.green })
    hi("NavicIconsNull",       { fg = p.yellow })
    hi("NavicIconsEnumMember", { fg = p.yellow })
    hi("NavicIconsStruct",     { fg = p.orange })
    hi("NavicIconsEvent",      { fg = p.red })
    hi("NavicIconsOperator",   { fg = p.ui_2 })
    hi("NavicIconsTypeParameter", { fg = p.green })
    hi("NavicText",            { fg = p.tx_2 })
    hi("NavicSeparator",       { fg = p.ui_2 })
end

return M
