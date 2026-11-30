#!/bin/bash
WALLPAPER_DIR="$HOME/Pictures/wallpapers"
SYMLINK_PATH="$HOME/.config/hypr/current_wallpaper"
cd "$WALLPAPER_DIR" || exit 1
IFS=$'\n'
SELECTED_WALL=$(for a in $(ls -t *.jpg *.png *.gif *.jpeg 2>/dev/null); do echo -en "$a\0icon\x1f$a\n"; done | rofi -dmenu -p "Wallpaper")
[ -z "$SELECTED_WALL" ] && exit 1
SELECTED_PATH="$WALLPAPER_DIR/$SELECTED_WALL"
awww img "$SELECTED_PATH" --transition-type grow --transition-pos 0.5,0.5 --transition-duration 1.5
matugen image "$SELECTED_PATH"
mkdir -p "$(dirname "$SYMLINK_PATH")"
ln -sf "$SELECTED_PATH" "$SYMLINK_PATH"
killall waybar; waybar -c ~/.config/waybar/config -s ~/.config/waybar/style.css &
