-- [dashboard] ----------------------------------------------------------------
-- plugin-free start screen: gt3 rs side profile, a few actions, startup time.
-- shows when nvim starts with no file args; `:Dashboard` reopens it.

local M = {}

local car = {
	[==[                                                     ____________________ ]==],
	[==[                                                    [____________________]]==],
	[==[                            _.--""""""""""--._          ||          ||    ]==],
	[==[                       _.-"`  |    |        `"-._       ||          ||    ]==],
	[==[                  _.-"`       |    |             `"-.___||__________||___ ]==],
	[==[           __.--"`____________|____|_____________________________________`\]==],
	[==[       _.-"   .-""""-.     |       |      |               .-""""-.     ._  |]==],
	[==[     ."     .'  .--.  '.   |       |      |             .'  .--.  '.   |_| |]==],
	[==[    |______/   /    \   \__|_______|______|____________/   /    \   \______|]==],
	[==[    `-----|   |  ()  |   |----------------------------|   |  ()  |   |---' ]==],
	[==[           \   \    /   /                              \   \    /   /     ]==],
	[==[            '.  '--'  .'                                '.  '--'  .'      ]==],
	[==[              '-....-'                                    '-....-'        ]==],
}

-- column ranges (0-based, end exclusive) drawn in the wheel colour
local wheels = { { 10, 26 }, { 54, 71 } }
local wheel_rows = { [7] = true, [8] = true, [9] = true, [10] = true, [11] = true, [12] = true, [13] = true }

local actions = {
	{ key = "f", icon = "󰈞", label = "find file", cmd = "Pick files" },
	{ key = "r", icon = "󰋚", label = "recent", cmd = "lua MiniExtra.pickers.oldfiles()" },
	{ key = "/", icon = "󰱼", label = "grep", cmd = "Pick grep_live" },
	{ key = "e", icon = "󰉋", label = "explore", cmd = "Oil --float --preview" },
	{ key = "l", icon = "󰊢", label = "lazygit", cmd = "LazyGit" },
	{ key = "o", icon = "󰄬", label = "agenda", cmd = "Org agenda" },
	{ key = "u", icon = "󰚰", label = "update plugins", cmd = "lua vim.pack.update()" },
	{ key = "q", icon = "󰩈", label = "quit", cmd = "qa" },
}

local ns = vim.api.nvim_create_namespace("dashboard")

local function set_hls()
	local hl = vim.api.nvim_set_hl
	local get = function(name) return vim.api.nvim_get_hl(0, { name = name, link = false }) end
	local accent = get("Statement").fg or get("ErrorMsg").fg
	hl(0, "DashboardCar", { fg = get("Normal").fg })
	hl(0, "DashboardWing", { fg = get("Normal").fg, bold = true })
	hl(0, "DashboardWheel", { fg = get("LineNr").fg })
	hl(0, "DashboardTitle", { fg = accent, bold = true })
	hl(0, "DashboardKey", { fg = accent, bold = true })
	hl(0, "DashboardIcon", { fg = get("Function").fg })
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
	local art_w = 0
	for _, l in ipairs(car) do art_w = math.max(art_w, vim.fn.strdisplaywidth(l)) end
	local show_car = width >= art_w + 2

	local lines, marks = {}, {}
	local function add(text, hls)
		table.insert(lines, text)
		if hls then
			for _, h in ipairs(hls) do
				table.insert(marks, { #lines - 1, h[1], h[2], h[3] })
			end
		end
	end

	-- car
	local art_pad = math.floor((width - art_w) / 2)
	if show_car then
		for i, l in ipairs(car) do
			local row = string.rep(" ", art_pad) .. l
			local hls = { { art_pad, art_pad + #l, i <= 2 and "DashboardWing" or "DashboardCar" } }
			if wheel_rows[i] then
				for _, r in ipairs(wheels) do
					table.insert(hls, { art_pad + r[1], art_pad + r[2], "DashboardWheel" })
				end
			end
			add(row, hls)
		end
		add("")
	end

	local title, tp = center("G T 3   R S", width)
	add(title, { { tp, #title, "DashboardTitle" } })
	local sub, sp = center("墨  ink & seal red", width)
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
	local foot, fp = center(string.format("0-100 in %s  ·  %d plugins  ·  nvim %s", ms, plugins,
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
	local first = top + (show_car and #car + 1 or 0) + 4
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
