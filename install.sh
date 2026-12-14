#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# Repository packages
sudo pacman -S --needed - < packages.txt

# AUR packages (requires yay/paru or another AUR helper)
if command -v yay >/dev/null 2>&1; then
    yay -S --needed - < aur-packages.txt
elif command -v paru >/dev/null 2>&1; then
    paru -S --needed - < aur-packages.txt
else
    echo "No AUR helper found; install aur-packages.txt manually." >&2
fi

# User configuration
cp -a home/. "$HOME/"
chmod +x "$HOME"/bin/* 2>/dev/null || true

# Optional scrolling layout plugin, built against the installed Hyprland.
if [ ! -f "$HOME/.local/share/hypr/plugins/hyprscrolling.so" ]; then
    "$HOME/bin/hyprscrolling-install" ||
        echo "hyprscrolling build failed; Hyprland stays on the dwindle layout." >&2
fi

# System files
sudo install -Dm755 usr/local/bin/touchpad-toggle /usr/local/bin/touchpad-toggle
sudo install -Dm644 etc/keyd/default.conf /etc/keyd/default.conf
sudo install -Dm440 etc/sudoers.d/keyd-listen /etc/sudoers.d/keyd-listen
sudo install -Dm440 etc/sudoers.d/touchpad-toggle /etc/sudoers.d/touchpad-toggle
sudo install -Dm440 etc/sudoers.d/keyd-toggle /etc/sudoers.d/keyd-toggle
sudo install -Dm644 etc/systemd/system/keyd.service.d/10-restart.conf /etc/systemd/system/keyd.service.d/10-restart.conf
sudo install -Dm644 etc/systemd/system/greetd.service.d/10-keyd-reset.conf /etc/systemd/system/greetd.service.d/10-keyd-reset.conf
sudo install -Dm644 etc/greetd/config.toml /etc/greetd/config.toml
sudo install -Dm644 var/lib/noctalia-greeter/greeter.toml /var/lib/noctalia-greeter/greeter.toml

sudo systemctl daemon-reload
sudo systemctl enable --now keyd
sudo systemctl enable greetd

# Apply Noctalia's wallpaper/color templates
if command -v noctalia >/dev/null 2>&1; then
    noctalia msg templates-apply || true
fi

# zsh as login shell
if [ "${SHELL:-}" != "/usr/bin/zsh" ]; then
    chsh -s /usr/bin/zsh "$USER" || true
fi

echo "Done. Re-login to apply zsh, greetd numlock, and keyd."
