-- ~/.config/hypr/hyprland.lua
-- Bark-themed Hyprland (0.55+ Lua config)

local mainMod  = "SUPER"
local terminal = "kitty"
local menu     = "fuzzel"

---------------------------------------------------------------------------
-- MONITORS  (run `hyprctl monitors all` and fix names/modes)
---------------------------------------------------------------------------
-- desktop: one main monitor. Replace DP-1 / mode with what `hyprctl monitors all` prints,
-- e.g. mode = "2560x1440@165"
hl.monitor({ output = "DP-1",  mode = "highrr", position = "0x0", scale = 1 })
-- catch-all for anything else you plug in
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

---------------------------------------------------------------------------
-- ENV
---------------------------------------------------------------------------
hl.env("XCURSOR_THEME", "macOS")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- NVIDIA (proprietary driver, Turing+)
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("NVD_BACKEND", "direct")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

---------------------------------------------------------------------------
-- AUTOSTART
---------------------------------------------------------------------------
hl.on("hyprland.start", function()
  -- OpenRC has no user services: start audio, polkit agent and portals here
  hl.exec_cmd("gentoo-pipewire-launcher restart")
  hl.exec_cmd("/usr/libexec/hyprpolkitagent")
  hl.exec_cmd("dbus-update-activation-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd("waybar")
  hl.exec_cmd([[swaybg -m fill -i "$HOME/Pictures/wallpapers/bark/familiar_sky_bark.png"]])
  hl.exec_cmd("mako")
  hl.exec_cmd("hyprctl setcursor macOS 24")
end)

---------------------------------------------------------------------------
-- LOOK (bark; matched to ~/Pictures/wallpapers/bark/familiar_sky_bark.png)
---------------------------------------------------------------------------
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 10,
    border_size = 2,
    col = {
      active_border = { colors = { "rgb(7cafc2)", "rgb(ba8baf)" }, angle = 45 },
      inactive_border = "rgba(2b2b2bcc)",
    },
    layout = "dwindle",
    resize_on_border = true,
  },
  decoration = {
    rounding = 12,
    blur = {
      enabled = true, size = 5, passes = 2,
      noise = 0.02, brightness = 0.9, contrast = 0.9,
    },
    shadow = { enabled = true, range = 18, render_power = 3, color = "rgba(000000aa)" },
  },
  dwindle = { preserve_split = true },
	cursor = { no_hardware_cursors = true },
  misc = {
    background_color = "rgb(101010)",
    disable_hyprland_logo = true,
    force_default_wallpaper = 0,
    focus_on_activate = true,
  },
  ecosystem = { no_update_news = true, no_donation_nag = true },
})

---------------------------------------------------------------------------
-- INPUT
---------------------------------------------------------------------------
hl.config({
  input = {
    kb_layout = "us",
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = { natural_scroll = true },
  },
})

-- 3-finger swipe between workspaces
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

---------------------------------------------------------------------------
-- RULES
---------------------------------------------------------------------------
-- ignore apps asking to maximize themselves (kitty does this), so new windows
-- always tile beside existing ones instead of stacking over a maximized one.
-- SUPER+F still fullscreens on purpose.
hl.window_rule({
  name = "no-app-maximize",
  match = { class = ".*" },
  suppress_event = "maximize",
})

-- no border when a window is alone on its workspace (mango's no_border_when_single)
hl.window_rule({
  name = "no-border-single",
  match = { float = false, workspace = "w[tv1]" },
  border_size = 0,
})

---------------------------------------------------------------------------
-- BINDS
---------------------------------------------------------------------------
-- apps
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + D",      hl.dsp.exec_cmd(menu))
-- brave-bin's launcher name varies by package version; the shell tries each
hl.bind(mainMod .. " + B",      hl.dsp.exec_cmd("brave-browser || brave-bin || brave"))

-- windows
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + T", hl.dsp.layout("togglesplit"))

-- focus (vim keys + arrows)
local dirs = { H = "left", J = "down", K = "up", L = "right",
               left = "left", down = "down", up = "up", right = "right" }
for key, dir in pairs(dirs) do
  hl.bind(mainMod .. " + " .. key,               hl.dsp.focus({ direction = dir }))
  hl.bind(mainMod .. " + SHIFT + " .. key,       hl.dsp.window.move({ direction = dir }))
end

-- resize with SUPER+CTRL+hjkl (hold to repeat)
local step = 40
hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.resize({ x = -step, y = 0 }), { repeating = true })
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.resize({ x =  step, y = 0 }), { repeating = true })
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.resize({ x = 0, y = -step }), { repeating = true })
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.resize({ x = 0, y =  step }), { repeating = true })

-- workspaces 1-10
for i = 1, 10 do
  local key = i % 10 -- 10 -> 0
  hl.bind(mainMod .. " + " .. key,           hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. key,   hl.dsp.window.move({ workspace = i }))
end

-- scroll through workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- scratchpad
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("scratch"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:scratch" }))

-- mouse: SUPER+LMB move, SUPER+RMB resize
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- screenshots
-- SUPER+SHIFT+X: drag a region | SUPER+SHIFT+W: click a window | SUPER+SHIFT+A: whole monitor
-- all copy to clipboard and save to ~/Pictures/Screenshots (script: ~/.local/bin/snip)
local snip = os.getenv("HOME") .. "/.local/bin/snip"
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd(snip .. " region"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(snip .. " window"))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(snip .. " screen"))

-- media keys (work on lockscreen, repeat when held)
local media = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), media)
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), media)
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s 5%+"), media)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"), media)

-- notifications
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("makoctl dismiss"))

-- session
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exit())
