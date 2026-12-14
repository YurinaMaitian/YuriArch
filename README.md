# YuriArch

My Arch Linux desktop setup: Hyprland + Noctalia, keyd global Vim layer,
window geometry memory, zsh + Starship, and the supporting system configs.

## Install

```bash
sudo pacman -S --needed - < packages.txt
yay -S --needed - < aur-packages.txt
./install.sh
```

`install.sh` copies `home/` into `$HOME`, installs the small set of `etc/`
files, enables `keyd` and `greetd`, and applies the Noctalia templates.

## Components

- **Hyprland** — Lua config in `home/.config/hypr/`
- **Noctalia** — shell theme, templates, lock/hyprlock colors
- **keyd** — global NORMAL/INSERT Vim layer; tap Tab = toggle, hold Tab = Super.
  `Super+Shift+F12` pauses/resumes keyd for SSH/remote passthrough. In SSH,
  use Shift+Tab for a literal Tab/completion and make sure the mode is INSERT.
- **hypr-window-memory** — remembers floating window geometry; generates
  Hyprland window rules so QQ/WeChat open at the remembered size
- **hyprlock** — frosted light lock screen; follows the current Noctalia
  wallpaper, or a fixed image at `~/.config/hypr/lock-wallpaper`
- **zsh + Starship** — shell and prompt; kitty forces zsh
- **kitty / fuzzel / GTK / fcitx5** — light Material You theming

## SSH

`home/.ssh/config` contains the GitHub and two VPS aliases. The VPS entries
use password authentication only and do not reference a key. No private keys
are included in this repository.

## Secrets

Never commit:

- private SSH keys
- `~/.config/opencode/memory-secrets.md`
- QQ/WeChat data
- browser profiles or tokens

The `.gitignore` already covers these paths.
