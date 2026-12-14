# Fallback: a tty1 login starts Hyprland, same as ~/.bash_profile.
if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
    exec /usr/bin/start-hyprland
fi
