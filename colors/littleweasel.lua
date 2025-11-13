-- color palette
local colors = {
	white = "#ffffff",
	black = "#000000",
	red = { light = "#e5847b", dark = "#290b08" },
	yellow = { light = "#c8bd70", dark = "#1f1d0c" },
	blue = { light = "#7e8bc9", dark = "#0d1120" },
	green = { light = "#94c1a3", dark = "#111e16" },
	zinc = {
		"#09090b", "#101011", "#18181b", "#27272a", "#3f3f46", "#52525b",
		"#71717a", "#a1a1aa", "#d4d4d8", "#e4e4e7", "#f4f4f5", "#fafafa"
	}
}

-- specification
local spec = {
	foreground = colors.white,
	background = { colors.black, unpack(colors.zinc) },
	primary = { "#ede0d4", "#e6ccb2", "#ddb892", "#b08968", "#7f5539" },
	diagnostics = {
		error = colors.red.light,
		warning = colors.yellow.light,
		info = colors.blue.light,
		hint = colors.green.light,
		ok = colors.white,
	},
	diff = {
		add = colors.green.dark,
		change = colors.zinc[1],
		delete = colors.red.dark,
		text = colors.zinc[5]
	}
}

-- editor
vim.api.nvim_set_hl(0, "ColorColumn", { bg = spec.background[2] })
vim.api.nvim_set_hl(0, "Conceal", { fg = spec.background[4] })
vim.api.nvim_set_hl(0, "Cursor", { fg = spec.background[1], bg = spec.foreground })
vim.api.nvim_set_hl(0, "lCursor", { link = "Cursor" })
vim.api.nvim_set_hl(0, "CursorIM", { link = "Cursor" })
vim.api.nvim_set_hl(0, "CursorColumn", { link = "CursorLine" })
vim.api.nvim_set_hl(0, "CursorLine", { bg = spec.background[2] })
vim.api.nvim_set_hl(0, "Directory", { fg = spec.foreground })
vim.api.nvim_set_hl(0, "DiffAdd", {  bg = spec.diff.add })
vim.api.nvim_set_hl(0, "DiffChange", {  bg = spec.diff.change })
vim.api.nvim_set_hl(0, "DiffDelete", {  bg = spec.diff.delete })
vim.api.nvim_set_hl(0, "DiffText", {  bg = spec.diff.text })
vim.api.nvim_set_hl(0, "EndOfBuffer", { fg = spec.background[2] })
vim.api.nvim_set_hl(0, "TermCursor", { bg = spec.diagnostics.error })
vim.api.nvim_set_hl(0, "TermCursorNC", { bg = spec.diagnostics.error })
vim.api.nvim_set_hl(0, "ErrorMsg", { fg = spec.diagnostics.error })
vim.api.nvim_set_hl(0, "WinSeparator", { fg = spec.background[1] })
vim.api.nvim_set_hl(0, "VertSplit", { link = "WinSeparator" })
vim.api.nvim_set_hl(0, "Folded", { fg = spec.background[7], bg = spec.background[2] })
vim.api.nvim_set_hl(0, "FoldColumn", { link = "LineNr" })
vim.api.nvim_set_hl(0, "SignColumn", { link = "Normal" })
vim.api.nvim_set_hl(0, "SignColumnSB", { link = "SignColumn" })
vim.api.nvim_set_hl(0, "Substitute", { link = "Visual" })
vim.api.nvim_set_hl(0, "LineNr", { fg = spec.background[4] })
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = spec.foreground })
vim.api.nvim_set_hl(0, "MatchParen", { link = "Visual" })
vim.api.nvim_set_hl(0, "ModeMsg", { fg = spec.foreground })
vim.api.nvim_set_hl(0, "MoreMsg", { fg = spec.foreground })
vim.api.nvim_set_hl(0, "NonText", { fg = spec.background[4] })
vim.api.nvim_set_hl(0, "Normal", { fg = spec.foreground, bg = spec.background[1] })
vim.api.nvim_set_hl(0, "NormalNC", { link = "Normal" })
vim.api.nvim_set_hl(0, "NormalFloat", { link = "Normal" })
vim.api.nvim_set_hl(0, "FloatBorder", { fg = spec.foreground })
vim.api.nvim_set_hl(0, "Pmenu", { bg = spec.background[1] })
vim.api.nvim_set_hl(0, "PmenuSel", { link = "CursorLine" })
vim.api.nvim_set_hl(0, "PmenuSbar", { bg = spec.foreground })
vim.api.nvim_set_hl(0, "PmenuThumb", { bg = spec.foreground })
vim.api.nvim_set_hl(0, "Question", { link = "MoreMsg" })
vim.api.nvim_set_hl(0, "QuickFixLine", { link = "CursorLine" })
vim.api.nvim_set_hl(0, "Search", { reverse = true })
vim.api.nvim_set_hl(0, "IncSearch", { reverse = true })
vim.api.nvim_set_hl(0, "CurSearch", { link = "IncSearch" })
vim.api.nvim_set_hl(0, "SpecialKey", { link = "NonText" })
vim.api.nvim_set_hl(0, "SpellBad", { sp = spec.diagnostics.error, undercurl = true })
vim.api.nvim_set_hl(0, "SpellCap", { sp = spec.diagnostics.warning, undercurl = true })
vim.api.nvim_set_hl(0, "SpellLocal", { sp = spec.diagnostics.info, undercurl = true })
vim.api.nvim_set_hl(0, "SpellRare", { sp = spec.diagnostics.info, undercurl = true })
vim.api.nvim_set_hl(0, "StatusLine", { bg = spec.background[1] })
vim.api.nvim_set_hl(0, "StatusLineNC", { bg = spec.background[1] })
vim.api.nvim_set_hl(0, "TabLine", { link = "Normal" })
vim.api.nvim_set_hl(0, "TabLineFill", { link = "TabLine" })
vim.api.nvim_set_hl(0, "TabLineSel", { reverse = true, bold = true })
vim.api.nvim_set_hl(0, "Title", { link = "Special" })
vim.api.nvim_set_hl(0, "Visual", { bg = spec.background[7] })
vim.api.nvim_set_hl(0, "VisualNOS", { link = "Visual" })
vim.api.nvim_set_hl(0, "WarningMsg", { fg = spec.diagnostics.warning })
vim.api.nvim_set_hl(0, "Whitespace", { bg = spec.background[4] })
vim.api.nvim_set_hl(0, "WildMenu", { link = "Pmenu" })
vim.api.nvim_set_hl(0, "WinBar", { fg = spec.foreground, bg = spec.background[1], bold = true })
vim.api.nvim_set_hl(0, "WinBarNC", { fg = spec.background[4], bg = spec.background[1] })

-- syntax
vim.api.nvim_set_hl(0, "Comment", { fg = spec.primary[4] })
vim.api.nvim_set_hl(0, "Constant", { fg = spec.primary[1] })
vim.api.nvim_set_hl(0, "String", { fg = spec.primary[2] })
vim.api.nvim_set_hl(0, "Character", { link = "String" })
vim.api.nvim_set_hl(0, "Number", { link = "String" })
vim.api.nvim_set_hl(0, "Float", { link = "String" })
vim.api.nvim_set_hl(0, "Boolean", { link = "String" })
vim.api.nvim_set_hl(0, "Identifier", { fg = spec.foreground })
vim.api.nvim_set_hl(0, "Function", { fg = spec.foreground })
vim.api.nvim_set_hl(0, "Statement", { fg = spec.foreground })
vim.api.nvim_set_hl(0, "Conditional", { fg = spec.foreground })
vim.api.nvim_set_hl(0, "Repeat", { fg = spec.foreground })
vim.api.nvim_set_hl(0, "Label", { fg = spec.foreground })
vim.api.nvim_set_hl(0, "Operator", { fg = spec.background[8] })
vim.api.nvim_set_hl(0, "Keyword", { fg = spec.primary[1] })
vim.api.nvim_set_hl(0, "Exception", { link = "Keyword" })
vim.api.nvim_set_hl(0, "PreProc", { fg = spec.primary[5] })
vim.api.nvim_set_hl(0, "Include", { link = "PreProc" })
vim.api.nvim_set_hl(0, "Define", { link = "PreProc" })
vim.api.nvim_set_hl(0, "Macro", { link = "PreProc" })
vim.api.nvim_set_hl(0, "PreCondit", { link = "PreProc" })
vim.api.nvim_set_hl(0, "Type", { fg = spec.primary[3] })
vim.api.nvim_set_hl(0, "StorageClass", { link = "Type" })
vim.api.nvim_set_hl(0, "Structure", { link = "Type" })
vim.api.nvim_set_hl(0, "Typedef", { link = "Type" })
vim.api.nvim_set_hl(0, "Special", { link = "Type" })
vim.api.nvim_set_hl(0, "SpecialChar", { link = "Special" })
vim.api.nvim_set_hl(0, "Tag", { link = "Special" })
vim.api.nvim_set_hl(0, "Delimiter", { fg = spec.background[9] })
vim.api.nvim_set_hl(0, "SpecialComment", { link = "Special" })
vim.api.nvim_set_hl(0, "Debug", { link = "Special" })
vim.api.nvim_set_hl(0, "Underlined", { underline = true })
vim.api.nvim_set_hl(0, "Bold", { bold = true })
vim.api.nvim_set_hl(0, "Italic", { italic = true })

-- treesitter syntax
vim.api.nvim_set_hl(0, "@keyword", { link = "Keyword" })
vim.api.nvim_set_hl(0, "@keyword.modifier", { fg = spec.primary[4] })
vim.api.nvim_set_hl(0, "@module.php", { fg = spec.primary[4] })

-- diagnostics
vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", { link = "DiagnosticUnderlineWarn" })
vim.api.nvim_set_hl(0, "DiagnosticError", { fg = spec.diagnostics.error })
vim.api.nvim_set_hl(0, "DiagnosticWarn", { fg = spec.diagnostics.warning })
vim.api.nvim_set_hl(0, "DiagnosticInfo", { fg = spec.diagnostics.info })
vim.api.nvim_set_hl(0, "DiagnosticHint", { fg = spec.diagnostics.hint })
vim.api.nvim_set_hl(0, "DiagnosticOk", { fg = spec.diagnostics.ok })
vim.api.nvim_set_hl(0, "DiagnosticSignError", { link = "DiagnosticError" })
vim.api.nvim_set_hl(0, "DiagnosticSignWarn", { link = "DiagnosticWarn"})
vim.api.nvim_set_hl(0, "DiagnosticSignInfo", { link = "DiagnosticInfo"  })
vim.api.nvim_set_hl(0, "DiagnosticSignHint", { link = "DiagnosticHint" })
vim.api.nvim_set_hl(0, "DiagnosticSignOk", { link = "DiagnosticOk" })
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextError", { link = "DiagnosticError" })
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextWarn", { link = "DiagnosticWarn"})
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextInfo", { link = "DiagnosticInfo"  })
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextHint", { link = "DiagnosticHint" })
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextOk", { link = "DiagnosticOk" })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { sp = spec.diagnostics.error, underline = true })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineWarn", { sp = spec.diagnostics.warning, underline = true })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineInfo", { sp = spec.diagnostics.info, underline = true })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineHint", { sp = spec.diagnostics.hint, underline = true })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineOk", { sp = spec.diagnostics.ok, undercurl = true })
