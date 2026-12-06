-- [statusline] ---------------------------------------------------------------
-- plugin-free. colours come from the active colorscheme's groups, so it follows
-- sumi/bark/whatever; rebuilt on ColorScheme.
--
--  NORMAL    main +1 ~2   init.lua ●   ✘ 1 ▲ 2        lua_ls  lua  ▆  42:7

local M = {}

local hi = function(group, text) return "%#" .. group .. "#" .. text .. "%*" end

local modes = {
	n = { "NORMAL", "Normal" },
	no = { "OP", "Normal" },
	nt = { "NORMAL", "Normal" },
	i = { "INSERT", "Insert" },
	ic = { "INSERT", "Insert" },
	v = { "VISUAL", "Visual" },
	V = { "V-LINE", "Visual" },
	["\22"] = { "V-BLOCK", "Visual" },
	s = { "SELECT", "Visual" },
	S = { "S-LINE", "Visual" },
	c = { "COMMAND", "Command" },
	cv = { "EX", "Command" },
	R = { "REPLACE", "Replace" },
	Rv = { "V-REPLACE", "Replace" },
	t = { "TERMINAL", "Term" },
	r = { "PROMPT", "Command" },
	["!"] = { "SHELL", "Term" },
}

local function mode()
	local m = vim.api.nvim_get_mode().mode
	local def = modes[m] or modes[m:sub(1, 1)] or { m:upper(), "Normal" }
	return hi("StlMode" .. def[2] .. "Cap", "")
		.. hi("StlMode" .. def[2], " " .. def[1] .. " ")
		.. hi("StlMode" .. def[2] .. "Cap", "")
end

local function git()
	local d = vim.b.gitsigns_status_dict
	local head = (d and d.head) or vim.b.gitsigns_head or vim.g.gitsigns_head
	if not head or head == "" then return "" end
	local out = hi("StlGit", "  " .. head)
	if d then
		if (d.added or 0) > 0 then out = out .. hi("StlAdd", " +" .. d.added) end
		if (d.changed or 0) > 0 then out = out .. hi("StlChange", " ~" .. d.changed) end
		if (d.removed or 0) > 0 then out = out .. hi("StlDelete", " -" .. d.removed) end
	end
	return out .. " "
end

local function file()
	local name = vim.api.nvim_buf_get_name(0)
	if name == "" then return hi("StlDim", " [scratch] ") end
	local tail = vim.fn.fnamemodify(name, ":t")
	local icon, icon_hl = "", "StlDim"
	local ok, icons = pcall(require, "mini.icons")
	if ok then icon, icon_hl = icons.get("file", tail) end
	local out = " " .. hi(icon_hl, icon) .. " " .. hi("StlFile", tail)
	if vim.bo.modified then out = out .. hi("StlModified", " ●") end
	if vim.bo.readonly or not vim.bo.modifiable then out = out .. hi("StlDim", " 󰌾") end
	return out .. " "
end

local function diagnostics()
	local m = vim.api.nvim_get_mode().mode
	if m == "c" or m == "t" then return "" end
	local s = vim.diagnostic.severity
	local out = ""
	for _, d in ipairs({
		{ s.ERROR, "✘", "DiagnosticError" },
		{ s.WARN, "▲", "DiagnosticWarn" },
		{ s.INFO, "●", "DiagnosticInfo" },
		{ s.HINT, "◆", "DiagnosticHint" },
	}) do
		local n = #vim.diagnostic.get(0, { severity = d[1] })
		if n > 0 then out = out .. hi(d[3], " " .. d[2] .. " " .. n) end
	end
	return out == "" and hi("StlDim", " λ") or out
end

local function lsp()
	local names = {}
	for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do table.insert(names, c.name) end
	if #names == 0 then return "" end
	return hi("StlDim", "  " .. table.concat(names, ",") .. " ")
end

local function filetype()
	local ft = vim.bo.filetype
	return ft == "" and "" or hi("StlDim", " " .. ft .. " ")
end

-- scroll position as a little fuel gauge
local bars = { "▁", "▂", "▃", "▄", "▅", "▆", "▇", "█" }
local function gauge()
	local cur, total = vim.fn.line("."), vim.fn.line("$")
	local i = math.max(1, math.ceil(cur / total * #bars))
	return hi("StlGauge", " " .. bars[i] .. " ")
end

local function position()
	return hi("StlPosCap", "") .. hi("StlPos", " %l:%-2c ") .. hi("StlPosCap", "")
end

local components = {
	mode = mode, git = git, file = file, diagnostics = diagnostics,
	lsp = lsp, filetype = filetype, gauge = gauge, position = position,
}
function _G._stl(name) return components[name]() end

local function set_hls()
	local get = function(name) return vim.api.nvim_get_hl(0, { name = name, link = false }) end
	local set = vim.api.nvim_set_hl
	local bg = get("Normal").bg
	local fg = get("Normal").fg
	local dim = get("Comment").fg

	set(0, "StatusLine", { fg = fg, bg = "NONE" })
	set(0, "StatusLineNC", { fg = dim, bg = "NONE" })

	-- mode pills: ink text on a coloured tab, rounded caps
	for name, src in pairs({
		Normal = get("Normal").fg,
		Insert = get("Statement").fg, -- seal red in sumi
		Visual = get("Type").fg,
		Command = get("Function").fg,
		Replace = get("Constant").fg,
		Term = get("Special").fg,
	}) do
		set(0, "StlMode" .. name, { fg = bg, bg = src, bold = true })
		set(0, "StlMode" .. name .. "Cap", { fg = src, bg = "NONE" })
	end

	set(0, "StlGit", { fg = get("Function").fg })
	set(0, "StlAdd", { fg = get("Added").fg or get("String").fg })
	set(0, "StlChange", { fg = get("Type").fg })
	set(0, "StlDelete", { fg = get("Statement").fg })
	set(0, "StlFile", { fg = fg, bold = true })
	set(0, "StlModified", { fg = get("Statement").fg })
	set(0, "StlDim", { fg = dim })
	set(0, "StlGauge", { fg = get("Statement").fg })
	set(0, "StlPos", { fg = bg, bg = get("LineNr").fg, bold = true })
	set(0, "StlPosCap", { fg = get("LineNr").fg, bg = "NONE" })
end

function M.setup()
	set_hls()
	vim.api.nvim_create_autocmd("ColorScheme", {
		group = vim.api.nvim_create_augroup("statusline", { clear = true }),
		callback = set_hls,
	})

	local c = function(name) return '%{%v:lua._stl("' .. name .. '")%}' end
	vim.o.statusline = table.concat({
		" ", c("mode"), " ", c("git"), c("file"), "%<", c("diagnostics"),
		"%=",
		c("lsp"), c("filetype"), c("gauge"), c("position"), " ",
	})
	vim.o.laststatus = 3 -- one global bar, like a single dash cluster
	vim.o.showmode = false
end

return M
