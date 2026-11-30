#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing desktop configuration..."

mkdir -p "$HOME/.config"
BACKUP="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP"

for app in hypr quickshell kitty fish; do
    if [[ -d "$DOTFILES/config/$app" ]]; then
        if [[ -e "$HOME/.config/$app" || -L "$HOME/.config/$app" ]]; then
            mv "$HOME/.config/$app" "$BACKUP/$app"
        fi

        cp -a "$DOTFILES/config/$app" "$HOME/.config/$app"
        echo "Installed $app"
    fi
done

echo "Installation complete."
echo "Previous configs backed up to $BACKUP"
echo "Log out and back in to apply all changes."
