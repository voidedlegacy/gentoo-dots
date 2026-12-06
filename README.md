# gentoo-dots

Bark-themed Hyprland (Lua config, 0.55+) desktop on Gentoo (OpenRC, NVIDIA).
Colors from [if-not-nil/bark](https://github.com/if-not-nil/bark).

| | |
|---|---|
| WM | Hyprland (`config/hypr/hyprland.lua`) |
| Bar / launcher / notifications | waybar, fuzzel, mako |
| Terminal | kitty + tmux, fish + starship |
| Editor | neovim (`bark` colorscheme) |
| GTK | adw-gtk3-dark + bark `gtk.css` |
| Browser | Brave, unpacked theme in `brave/bark` |
| Font / cursor | Maple Mono NF, macOS cursor |

## Install
    ./install.sh

Run it from inside Hyprland so the GTK settings apply. Then set your monitor in the
MONITORS block of `~/.config/hypr/hyprland.lua` (`hyprctl monitors all`) and relog.

Not included: Maple Mono NF (`~/.local/share/fonts`), macOS cursor (`~/.local/share/icons`).
