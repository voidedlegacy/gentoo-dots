-- [polish] -------------------------------------------------------------------
-- cosmetic layer on top of whatever colorscheme is active (bark/sumi/hanami/
-- yakisugi). like the statusline, every colour is pulled from the theme's own
-- groups and re-derived on ColorScheme, so nothing here hardcodes a palette.
-- remove `require("polish").setup()` from init.lua to turn all of it off.

local M = {}

local get = function(name) return vim.api.nvim_get_hl(0, { name = name, link = false }) end
local set = vim.api.nvim_set_hl

-- same glyphs as the statusline, so signs / virtual text / bar all agree
M.diag_icons = { ERROR = "✘", WARN = "▲", INFO = "●", HINT = "◆" }

local function set_hls()
	local dim = get("Comment").fg
	local faint = get("LineNrAbove").fg or dim
	local float_bg = get("NormalFloat").bg

	-- thin hairline splits instead of solid blocks
	set(0, "WinSeparator", { fg = faint, bg = "NONE" })
	set(0, "VertSplit", { link = "WinSeparator" })

	-- floats: keep the theme's float bg, but give the border a quiet line colour
	set(0, "FloatBorder", { fg = faint, bg = float_bg })
	set(0, "FloatTitle", { fg = get("Title").fg, bg = float_bg, bold = true })

	-- signs sit on a transparent gutter, no grey tiles behind them
	for _, g in ipairs({ "GitSignsAdd", "GitSignsChange", "GitSignsDelete", "GitSignsTopdelete",
		"GitSignsChangedelete", "GitSignsUntracked" }) do
		local h = get(g)
		if h.fg then set(0, g, { fg = h.fg, bg = "NONE" }) end
	end
	for _, s in ipairs({ "Error", "Warn", "Info", "Hint", "Ok" }) do
		set(0, "DiagnosticSign" .. s, { fg = get("Diagnostic" .. s).fg, bg = "NONE" })
		-- undercurl reads nicer than a hard underline; colour stays the theme's
		local u = get("DiagnosticUnderline" .. s)
		set(0, "DiagnosticUnderline" .. s, { sp = u.sp or get("Diagnostic" .. s).fg, undercurl = true })
	end
	set(0, "SignColumn", { fg = get("SignColumn").fg, bg = "NONE" })

	-- quiet indent guides, the current scope picks up the accent
	set(0, "MiniIndentscopeSymbol", { fg = faint, nocombine = true })

	-- picker: prompt line gets the accent, matches pop
	set(0, "MiniPickBorder", { link = "FloatBorder" })
	set(0, "MiniPickBorderText", { link = "FloatTitle" })

	-- completion menu borders
	set(0, "BlinkCmpMenuBorder", { link = "FloatBorder" })
	set(0, "BlinkCmpDocBorder", { link = "FloatBorder" })
	set(0, "BlinkCmpSignatureHelpBorder", { link = "FloatBorder" })

	-- yank flash uses the theme's search colour
	set(0, "YankFlash", { link = "IncSearch" })
end

function M.setup()
	-- [options] ----------------------------------------------------------------
	vim.o.winborder = "rounded"
	vim.o.smoothscroll = true
	vim.o.termguicolors = true
	vim.o.pumblend = 0
	vim.opt.fillchars:append({ vert = "│", horiz = "─", horizup = "┴", horizdown = "┬",
		vertleft = "┤", vertright = "├", verthoriz = "┼" })

	-- [diagnostics] ------------------------------------------------------------
	local sev = vim.diagnostic.severity
	vim.diagnostic.config({
		severity_sort = true,
		underline = true,
		update_in_insert = false,
		signs = {
			text = {
				[sev.ERROR] = M.diag_icons.ERROR,
				[sev.WARN] = M.diag_icons.WARN,
				[sev.INFO] = M.diag_icons.INFO,
				[sev.HINT] = M.diag_icons.HINT,
			},
		},
		virtual_text = {
			spacing = 2,
			prefix = function(d) return M.diag_icons[sev[d.severity]] or "●" end,
		},
		float = { border = "rounded", source = "if_many", header = "", prefix = " " },
	})

	-- [hover / signature] -------------------------------------------------------
	-- winborder covers these on 0.11+, but pad them a touch so text isn't jammed
	-- against the border
	local hover = vim.lsp.buf.hover
	vim.lsp.buf.hover = function(opts)
		return hover(vim.tbl_extend("keep", opts or {}, { border = "rounded", max_width = 80 }))
	end

	set_hls()
	vim.api.nvim_create_autocmd("ColorScheme", {
		group = vim.api.nvim_create_augroup("polish", { clear = true }),
		callback = set_hls,
	})
end

-- gitsigns: thin bars instead of the default chunky glyphs
M.gitsigns_signs = {
	add = { text = "▎" },
	change = { text = "▎" },
	delete = { text = "" },
	topdelete = { text = "" },
	changedelete = { text = "▎" },
	untracked = { text = "┆" },
}

-- mini.pick: centered rounded float instead of the bottom-left box
M.pick_window = {
	prompt_prefix = "   ",
	prompt_caret = "▏",
	config = function()
		local h = math.floor(vim.o.lines * 0.6)
		local w = math.floor(vim.o.columns * 0.6)
		return {
			anchor = "NW",
			height = h,
			width = w,
			row = math.floor((vim.o.lines - h) / 2),
			col = math.floor((vim.o.columns - w) / 2),
			border = "rounded",
		}
	end,
}

return M
