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
files, enables `keyd` and `greetd`, starts zram swap, and applies the Noctalia
templates. Add `zswap.enabled=0` to `GRUB_CMDLINE_LINUX_DEFAULT` (and run
`grub-mkconfig`) so zswap does not double-compress what zram already handles;
the installer prints a reminder if the option is missing.

## Components

- **Hyprland** — Lua config in `home/.config/hypr/`
- **Noctalia** — shell theme, templates, lock/hyprlock colors
- **keyd** — global NORMAL/INSERT Vim layer; tap Tab = toggle, hold Tab = Super.
  Tab uses `overloadt` so a quick tap does not emit a Super tap, which would
  disturb fcitx5's Chinese preedit.
  `Super+Shift+F12` is the global-Vim master switch (`bin/vim-mode`): when off,
  tap Tab types a literal Tab and hold Tab is still Super; the state is
  remembered in `~/.local/state/keyd-vim-mode` and re-applied at login.
  `Super+Ctrl+F12` pauses/resumes the whole of keyd for SSH/remote passthrough.
  In SSH, use Shift+Tab for a literal Tab/completion and make sure the mode is
  INSERT.
- **hypr-window-memory** — remembers floating window geometry; generates
  Hyprland window rules so QQ/WeChat open at the remembered size. Terminals
  are excluded so a kitty toggled floating once does not stay floating.
  Geometry is only tracked while a class has exactly one window: a rule matches
  the class, so it would also hit an app's dialogs (IntelliJ IDEA uses
  `jetbrains-idea` for the IDE *and* its Settings dialog). Classes seen with
  several windows at once are recorded in the state file and never managed.
- **zram** — 8 GiB zstd swap on a zram device (`etc/systemd/zram-generator.conf`),
  with `vm.swappiness=100` and no zswap (`zswap.enabled=0` on the kernel command
  line; zswap would compress the pages a second time before they reach zram).
- **scrolling layout** — Hyprland's built-in Niri-style scrolling layout
  (`general:layout = "scrolling"`, no plugin). Windows live in columns on a
  horizontal tape; `Super+hjkl` focuses and scrolls the tape, `Super+.`/`,`
  scroll by column, and `Super+=`/`-` resizes. Column keys are documented in
  `home/.config/hypr/keybinds.md`.
- **hyprexpose** — Niri-style workspace overview on `Super+R`: a full-screen
  light overlay with live window thumbnails per workspace. A daemon started at
  login; `bin/hyprexpose-toggle` sends `SIGUSR1` to open/close it. Colours and
  card layout live in `home/.config/hyprexpose/config.toml`.
- **hyprlock** — frosted light lock screen; follows the current Noctalia
  wallpaper, or a fixed image at `~/.config/hypr/lock-wallpaper`
- **zsh + Starship** — shell and prompt; kitty forces zsh
- **kitty / fuzzel / GTK / fcitx5** — light Material You theming

## SSH

`home/.ssh/config` contains the GitHub and two VPS aliases. The VPS entries
use password authentication only and do not reference a key. No private keys
are included in this repository.

Kitty sets `TERM=xterm-256color` in `home/.config/kitty/kitty.conf` because
the VPS images do not ship the `xterm-kitty` terminfo entry. Without it, zsh
on the remote host reprints the line on every keystroke and SSH input looks
duplicated even though commands execute correctly. Open a new kitty window
after changing this option; existing terminals keep their old `TERM`.

## Secrets

Never commit:

- private SSH keys
- `~/.config/opencode/memory-secrets.md`
- QQ/WeChat data
- browser profiles or tokens

The `.gitignore` already covers these paths.
