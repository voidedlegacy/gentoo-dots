-- [dashboard] ----------------------------------------------------------------
-- plugin-free start screen: gentoo swirl, a few actions, startup time.
-- shows when nvim starts with no file args; `:Dashboard` reopens it.

local M = {}

local art = {
	[==[         -/oyddmdhs+:.                ]==],
	[==[     -odNMMMMMMMMNNmhy+-`             ]==],
	[==[   -yNMMMMMMMMMMMNNNmmdhy+-           ]==],
	[==[ `omMMMMMMMMMMMMNmdmmmmddhhy/`        ]==],
	[==[ omMMMMMMMMMMMNhhyyyohmdddhhhdo`      ]==],
	[==[.ydMMMMMMMMMMdhs++so/smdddhhhhdm+`    ]==],
	[==[ oyhdmNMMMMMMMNdyooydmddddhhhhyhNd.   ]==],
	[==[  :oyhhdNNMMMMMMMNNNmmdddhhhhhyymMh   ]==],
	[==[    .:+sydNMMMMMNNNmmmdddhhhhhhmMmy   ]==],
	[==[       /mMMMMMMNNNmmmdddhhhhhmMNhs:   ]==],
	[==[    `oNMMMMMMMNNNmmmddddhhdmMNhs+`    ]==],
	[==[  `sNMMMMMMMMNNNmmmdddddmNMmhs/.      ]==],
	[==[ /NMMMMMMMMNNNNmmmdddmNMNdso:`        ]==],
	[==[+MMMMMMMNNNNNmmmmdmNMNdso/-           ]==],
	[==[yMMNNNNNNNmmmmmNNMmhs+/-`             ]==],
	[==[/hMMNNNNNNNNMNdhs++/-`                ]==],
	[==[`/ohdmmddhys+++/:.`                   ]==],
	[==[  `-//////:--.                        ]==],
}

-- each glyph's density picks a shade, so the swirl reads as lit from the top-left
local shade = {}
for c in ("MN"):gmatch(".") do shade[c] = "DashboardArtHi" end
for c in ("md"):gmatch(".") do shade[c] = "DashboardArtMid" end
for c in ("hy"):gmatch(".") do shade[c] = "DashboardArtLow" end
for c in ("so+/:-.`"):gmatch(".") do shade[c] = "DashboardArtEdge" end

-- compact swirl for short or narrow windows (the big one needs ~30 rows)
local art_small = {
	[==[ _-----_   ]==],
	[==[(       \  ]==],
	[==[\    0   \ ]==],
	[==[ \        )]==],
	[==[ /      _/ ]==],
	[==[(     _-   ]==],
	[==[\____-     ]==],
}
local shade_small = {}
for c in ("0"):gmatch(".") do shade_small[c] = "DashboardArtHi" end
for c in ("()\\/"):gmatch(".") do shade_small[c] = "DashboardArtMid" end
for c in ("_-"):gmatch(".") do shade_small[c] = "DashboardArtLow" end

local actions = {
	{ key = "f", icon = "󰈞", label = "find file", cmd = "Pick files" },
	{ key = "r", icon = "󰋚", label = "recent", cmd = "lua MiniExtra.pickers.oldfiles()" },
	{ key = "/", icon = "󰱼", label = "grep", cmd = "Pick grep_live" },
	{ key = "e", icon = "󰉋", label = "explore", cmd = "Oil --float --preview" },
	{ key = "l", icon = "󰊢", label = "lazygit", cmd = "LazyGit" },
	{ key = "o", icon = "󰄬", label = "agenda", cmd = "Org agenda" },
	{ key = "u", icon = "󰚰", label = "emerge --sync", cmd = "lua vim.pack.update()" },
	{ key = "q", icon = "󰩈", label = "quit", cmd = "qa" },
}

local ns = vim.api.nvim_create_namespace("dashboard")

local function set_hls()
	local hl = vim.api.nvim_set_hl
	local get = function(name) return vim.api.nvim_get_hl(0, { name = name, link = false }) end
	-- gentoo purples (official #54487a / #61538d / #dddaec, plus two in-betweens)
	hl(0, "DashboardArtHi", { fg = "#dddaec", bold = true })
	hl(0, "DashboardArtMid", { fg = "#a99bd8" })
	hl(0, "DashboardArtLow", { fg = "#7b68c4" })
	hl(0, "DashboardArtEdge", { fg = "#61538d" })
	hl(0, "DashboardTitle", { fg = "#a99bd8", bold = true })
	hl(0, "DashboardKey", { fg = "#a99bd8", bold = true })
	hl(0, "DashboardIcon", { fg = "#7b68c4" })
	hl(0, "DashboardLabel", { fg = get("Normal").fg })
	hl(0, "DashboardDim", { fg = get("Comment").fg })
end

local function center(text, width)
	local pad = math.max(0, math.floor((width - vim.fn.strdisplaywidth(text)) / 2))
	return string.rep(" ", pad) .. text, pad
end

local function render(buf, win)
	local width = vim.api.nvim_win_get_width(win)
	local height = vim.api.nvim_win_get_height(win)
	-- menu + title + footer take 10 rows; pick the biggest art that still fits
	local function fits(a)
		local w = 0
		for _, l in ipairs(a) do w = math.max(w, vim.fn.strdisplaywidth(l)) end
		return width >= w + 2 and height >= #a + 11, w
	end
	local art, shade, art_w = art, shade, 0
	local ok, w = fits(art)
	if ok then
		art_w = w
	else
		ok, w = fits(art_small)
		if ok then art, shade, art_w = art_small, shade_small, w end
	end
	local show_art = ok

	local lines, marks = {}, {}
	local function add(text, hls)
		table.insert(lines, text)
		if hls then
			for _, h in ipairs(hls) do
				table.insert(marks, { #lines - 1, h[1], h[2], h[3] })
			end
		end
	end

	-- swirl: run-length the shade groups along each row
	local art_pad = math.floor((width - art_w) / 2)
	if show_art then
		for _, l in ipairs(art) do
			local hls, run_start, run_grp = {}, nil, nil
			for i = 1, #l + 1 do
				local g = shade[l:sub(i, i)]
				if g ~= run_grp then
					if run_grp then table.insert(hls, { art_pad + run_start - 1, art_pad + i - 1, run_grp }) end
					run_start, run_grp = i, g
				end
			end
			add(string.rep(" ", art_pad) .. l, hls)
		end
		add("")
	end

	local title, tp = center("G E N T O O", width)
	add(title, { { tp, #title, "DashboardTitle" } })
	local sub, sp = center("built from source, by hand", width)
	add(sub, { { sp, #sub, "DashboardDim" } })
	add("")

	-- actions, two per row like a gauge cluster
	local col_w, rows = 24, math.ceil(#actions / 2)
	local block_w = col_w * 2
	local bpad = math.floor((width - block_w) / 2)
	for r = 1, rows do
		local text, hls = string.rep(" ", bpad), {}
		for c = 0, 1 do
			local a = actions[(r - 1) * 2 + c + 1]
			if a then
				local start = #text
				local key = "[" .. a.key .. "]"
				local cell = key .. " " .. a.icon .. "  " .. a.label
				table.insert(hls, { start, start + #key, "DashboardKey" })
				table.insert(hls, { start + #key + 1, start + #key + 1 + #a.icon, "DashboardIcon" })
				table.insert(hls, { start + #key + 1 + #a.icon, start + #cell, "DashboardLabel" })
				text = text .. cell .. string.rep(" ", col_w - vim.fn.strdisplaywidth(cell))
			end
		end
		add(text, hls)
	end

	-- footer: startup time + plugin count
	add("")
	local ms = M.startup_ms and string.format("%.1f ms", M.startup_ms) or "—"
	local plugins = #vim.pack.get()
	local foot, fp = center(string.format("emerged in %s  ·  %d packages  ·  nvim %s", ms, plugins,
		tostring(vim.version())), width)
	add(foot, { { fp, #foot, "DashboardDim" } })

	-- vertical centering
	local top = math.max(0, math.floor((height - #lines) / 2))
	for _ = 1, top do table.insert(lines, 1, "") end

	vim.bo[buf].modifiable = true
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
	vim.bo[buf].modifiable = false
	vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
	for _, m in ipairs(marks) do
		vim.api.nvim_buf_set_extmark(buf, ns, m[1] + top, m[2], { end_col = math.min(m[3], #lines[m[1] + top + 1]), hl_group = m[4] })
	end

	-- park the cursor on the first action key
	local first = top + (show_art and #art + 1 or 0) + 4
	local l = lines[first] or ""
	local c = l:find("%[") or 1
	pcall(vim.api.nvim_win_set_cursor, win, { first, c - 1 })
end

function M.open()
	local buf = vim.api.nvim_get_current_buf()
	if vim.api.nvim_buf_get_name(buf) ~= "" or vim.bo[buf].modified or vim.api.nvim_buf_line_count(buf) > 1 then
		buf = vim.api.nvim_create_buf(false, true)
		vim.api.nvim_set_current_buf(buf)
	end
	local win = vim.api.nvim_get_current_win()

	vim.bo[buf].buftype = "nofile"
	vim.bo[buf].bufhidden = "wipe"
	vim.bo[buf].swapfile = false
	vim.bo[buf].filetype = "dashboard"
	for opt, val in pairs({
		number = false, relativenumber = false, cursorline = false, signcolumn = "no",
		foldcolumn = "0", list = false, wrap = false, colorcolumn = "", statuscolumn = "",
	}) do
		vim.wo[win][0][opt] = val
	end

	set_hls()
	render(buf, win)

	for _, a in ipairs(actions) do
		vim.keymap.set("n", a.key, "<cmd>" .. a.cmd .. "<cr>", { buffer = buf, nowait = true, silent = true })
	end
	vim.keymap.set("n", "<cr>", function()
		local key = vim.api.nvim_get_current_line():sub(vim.fn.col("."), -1):match("^%[(.)%]")
			or vim.api.nvim_get_current_line():match("%[(.)%]")
		for _, a in ipairs(actions) do
			if a.key == key then return vim.cmd(a.cmd) end
		end
	end, { buffer = buf })

	local group = vim.api.nvim_create_augroup("dashboard", { clear = true })
	vim.api.nvim_create_autocmd("VimResized", {
		group = group,
		buffer = buf,
		callback = function() if vim.api.nvim_win_is_valid(win) then render(buf, win) end end,
	})
	vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_hls })
end

function M.setup()
	vim.api.nvim_create_user_command("Dashboard", M.open, {})
	vim.api.nvim_create_autocmd("VimEnter", {
		once = true,
		callback = function()
			if vim.fn.argc() > 0 or vim.api.nvim_buf_line_count(0) > 1 or vim.api.nvim_buf_get_name(0) ~= "" then
				return
			end
			-- stdin (`cmd | nvim -`) leaves an unnamed buffer with content; skip that too
			if vim.g.read_from_stdin then return end
			M.startup_ms = (vim.uv.hrtime() - M.t0) / 1e6
			M.open()
		end,
	})
	vim.api.nvim_create_autocmd("StdinReadPre", { once = true, callback = function() vim.g.read_from_stdin = true end })
end

M.t0 = vim.uv.hrtime()
return M
