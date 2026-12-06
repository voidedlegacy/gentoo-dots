#!/usr/bin/env bash
# gentoo-dots installer: copies configs into ~/.config (backing up what it replaces),
# sets the GTK theme/cursor, and puts the wallpaper in place.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
STAMP="$(date +%Y%m%d-%H%M%S)"
backup() { if [ -e "$1" ]; then mv "$1" "$1.bak-$STAMP"; echo "  backed up $1"; fi; }

mkdir -p "$CFG"
for src in "$HERE"/config/*; do
  name="$(basename "$src")"
  backup "$CFG/$name"
  cp -r "$src" "$CFG/$name"
  echo "  installed $name"
done
backup "$HOME/.tmux.conf"; cp "$HERE/tmux.conf" "$HOME/.tmux.conf"

mkdir -p "$HOME/Pictures"
# top-level images go in ~/Pictures; folders (e.g. tokyonight/) in ~/Pictures/wallpapers
mkdir -p "$HOME/Pictures/wallpapers"
for w in "$HERE"/wallpaper/*; do
  if [ -d "$w" ]; then
    cp -r --update=none "$w" "$HOME/Pictures/wallpapers/"
  else
    [ -f "$HOME/Pictures/$(basename "$w")" ] || cp "$w" "$HOME/Pictures/"
  fi
done

mkdir -p "$HOME/.local/bin"
for b in "$HERE"/bin/*; do
  backup "$HOME/.local/bin/$(basename "$b")"
  install -m 755 "$b" "$HOME/.local/bin/"
  echo "  installed bin/$(basename "$b")"
done

mkdir -p "$HOME/.local/share/icons/default"
printf '[Icon Theme]\nInherits=macOS\n' > "$HOME/.local/share/icons/default/index.theme"

# gsettings needs the session bus: run this from inside Hyprland, not a bare TTY
if command -v gsettings >/dev/null && [ -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]; then
  gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'
  gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
  gsettings set org.gnome.desktop.interface font-name 'Maple Mono NF 11'
  gsettings set org.gnome.desktop.interface cursor-theme 'macOS'
  gsettings set org.gnome.desktop.interface cursor-size 24
else
  echo "!! no session bus: re-run inside Hyprland to apply GTK gsettings"
fi
fc-cache -f >/dev/null 2>&1 || true
echo "done. Brave theme: brave://extensions -> Developer mode -> Load unpacked -> $HERE/brave/bark"
