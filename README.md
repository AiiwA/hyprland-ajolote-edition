# 🍎 Hyprland macOS Rice — by AwiwA

> A heavily polished, macOS-inspired Hyprland desktop environment for Fedora 43.
> Built from scratch with glassmorphism, buttery animations, a floating dock, and Catppuccin Mocha colors.

![Hyprland](https://img.shields.io/badge/Hyprland-v0.51+-blue?style=flat-square)
![Fedora](https://img.shields.io/badge/Fedora-43-blue?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

---

## 🧠 What is this?

This is a complete Hyprland rice (desktop customization) designed to look and feel like a **modern macOS desktop** — but with way more eye candy. Every config file was hand-tuned for visual coherence, smooth animations, and daily usability on a Wayland session.

**Design philosophy:** Glass everywhere. Bouncy animations. A dock that feels like macOS. Everything Catppuccin Mocha. No clutter.

---

## 📸 Components

| Component | Tool | Purpose |
|-----------|------|---------|
| **Window Manager** | Hyprland v0.51+ | Tiling compositor with animations, blur, shadows |
| **Top Bar** | Waybar (instance 1) | System info: workspaces, CPU, RAM, clock, notifications, MPRIS, cava visualizer |
| **Bottom Dock** | Waybar (instance 2) | macOS-style app launcher dock with hover magnification |
| **App Launcher** | Wofi | Spotlight-style centered search (drun mode) |
| **Wallpaper** | Hyprpaper | Static wallpaper daemon |
| **Notifications** | SwayNotificationCenter | Notification daemon |
| **Audio Visualizer** | Cava → Waybar | Pipewire audio bars rendered as Unicode block chars in the top bar |
| **Terminal** | Kitty | GPU-accelerated terminal |
| **Clipboard** | cliphist + wl-clipboard | Clipboard history with wofi picker |
| **Screenshots** | grim + slurp | Area/fullscreen screenshots to clipboard |
| **Power Menu** | Wofi (dmenu mode) | Shutdown / Reboot / Logout / Suspend / Lock |

---

## 📂 File Structure

```
hyprland-rice/
├── hypr/
│   ├── hyprland.conf          # Main Hyprland config (animations, keybinds, rules, blur)
│   ├── hyprpaper.conf         # Wallpaper config
│   └── scripts/
│       └── powermenu.sh       # Wofi-based power menu (shutdown/reboot/logout/suspend/lock)
├── waybar/
│   ├── config                 # Top bar: workspaces, MPRIS, cava, CPU, RAM, clock, notifications
│   ├── style.css              # Top bar CSS: Catppuccin Mocha glassmorphism
│   ├── dock-config            # Bottom dock: app icons (Firefox, Kitty, Code, Dolphin, etc.)
│   └── dock-style.css         # Dock CSS: transparent pill, hover magnification per icon
├── wofi/
│   ├── config                 # Spotlight-style launcher settings (centered, 550x400)
│   └── style.css              # Glassmorphism dark theme for wofi
├── cava/
│   ├── config                 # 12 bars, pipewire input, raw ASCII output to FIFO
│   └── cava_waybar.sh         # Reads FIFO → converts to bar chars (▁▂▃▄▅▆▇█) for waybar
├── install.sh                 # Automated installer for Fedora 43
└── README.md
```

---

## 🎨 Visual Design Decisions

### Color Palette — Catppuccin Mocha
```
Base:      #1e1e2e (background)
Surface:   rgba(255,255,255,0.05) (glass layers)
Blue:      #89b4fa (primary accent)
Mauve:     #cba6f7 (secondary accent)
Pink:      #f5c2e7 (tertiary)
Peach:     #fab387 (warnings, Firefox)
Green:     #a6e3a1 (success, Kitty, Spotify)
Red:       #f38ba8 (critical, power)
Yellow:    #f9e2af (notifications)
```

### Glassmorphism
- Waybar background: `rgba(17, 17, 27, 0.75)` — semi-transparent dark base
- Dock background: `rgba(17, 17, 27, 0.68)` — slightly more transparent
- All panels have `blur` enabled via Hyprland layer rules: `size=8, passes=3`
- Border: `rgba(255, 255, 255, 0.06)` — subtle white edge for glass depth
- **CRITICAL**: GTK CSS (used by Waybar) does NOT support `@keyframes`, `linear-gradient()`, or `box-shadow`. All hover effects use `transition-property` + `transition-duration` and `background-color` changes only.

### Animations (9 bezier curves)
- `overshoot` — dramatic fly-in with bounce-back
- `elastic` — rubber band spring for window open
- `bounce` — window move with spring feel
- `hyper` — aggressive overshoot for workspace switching
- `apple` — fluid macOS-style ease for fading
- `smoothOut` / `smoothIn` — window close/open assists
- `decel` — quick start, smooth landing
- `fluent` — continuous loop for border angle animation

### Bottom Dock
- Separate Waybar instance: `waybar -c dock-config -s dock-style.css`
- Icons grow from 24px → 32px on hover (simulates macOS dock magnification)
- Each icon has a unique hover color matching its brand
- Separator divides "primary apps" from "utilities"
- `layer: bottom` + `exclusive: true` so windows don't overlap it

---

## ⌨️ Keybindings

### Window Management
| Keys | Action |
|------|--------|
| `SUPER + Q` | Open terminal (Kitty) |
| `SUPER + C` | Kill active window |
| `SUPER + R` | Open app launcher (Wofi) |
| `SUPER + E` | Open file manager (Dolphin) |
| `SUPER + F` | Fullscreen |
| `SUPER + V` | Toggle floating |
| `ALT + Tab` | Cycle to next window (macOS Cmd+Tab style) |
| `ALT + Shift + Tab` | Cycle to previous window |
| `SUPER + Tab` | Switch to previous workspace |
| `SUPER + arrows / HJKL` | Move focus directionally |
| `SUPER + SHIFT + arrows` | Move window directionally |
| `SUPER + CTRL + arrows` | Resize window |
| `SUPER + mouse drag` | Move window (left click) / Resize (right click) |

### Workspaces
| Keys | Action |
|------|--------|
| `SUPER + 1-0` | Switch to workspace 1–10 |
| `SUPER + SHIFT + 1-0` | Move window to workspace 1–10 |
| `SUPER + S` | Toggle scratchpad |
| `SUPER + scroll` | Cycle workspaces |

### Utilities
| Keys | Action |
|------|--------|
| `Print` | Screenshot area → clipboard |
| `SUPER + Print` | Screenshot fullscreen → clipboard |
| `SUPER + SHIFT + Print` | Screenshot fullscreen → file |
| `SUPER + SHIFT + V` | Clipboard history picker |
| `SUPER + X` | Power menu |

---

## 🚀 Installation

### Prerequisites
- **Fedora 43** (or compatible Wayland distro)
- **Hyprland v0.51+** (important: older versions have different gesture options)

### Quick Install
```bash
chmod +x install.sh
./install.sh
```

### Manual Install

1. **Install packages:**
```bash
sudo dnf install -y waybar wofi hyprpaper kitty cava playerctl btop grim slurp \
  wl-clipboard brightnessctl network-manager-applet pavucontrol \
  SwayNotificationCenter nwg-look pipewire pipewire-pulseaudio wireplumber
```

2. **Install cliphist** (not in Fedora repos):
```bash
curl -L https://github.com/sentriz/cliphist/releases/download/v0.7.0/v0.7.0-linux-amd64 -o /usr/local/bin/cliphist
chmod +x /usr/local/bin/cliphist
```

3. **Install JetBrainsMono Nerd Font:**
```bash
mkdir -p ~/.local/share/fonts
cd /tmp && curl -LO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz
tar -xf JetBrainsMono.tar.xz -C ~/.local/share/fonts/
fc-cache -fv
```

4. **Copy configs:**
```bash
cp -r hypr/* ~/.config/hypr/
cp -r waybar/* ~/.config/waybar/
cp -r wofi/* ~/.config/wofi/
mkdir -p ~/.config/cava && cp -r cava/* ~/.config/cava/
chmod +x ~/.config/hypr/scripts/powermenu.sh
chmod +x ~/.config/cava/cava_waybar.sh
```

5. **Set a wallpaper:**
```bash
mkdir -p ~/Pictures/wallpapers
# Put your wallpaper at the path referenced in hypr/hyprpaper.conf
# Default: ~/Pictures/wallpapers/Night monochrome.jpg
```

6. **Log out and back into a Hyprland session.**

---

## ⚠️ Known Gotchas for AI Agents / Future Self

1. **Hyprland v0.51 removed `workspace_swipe` and `workspace_swipe_fingers`** from gestures. Only `workspace_swipe_distance`, `workspace_swipe_cancel_ratio`, `workspace_swipe_create_new`, `workspace_swipe_forever` are valid. If you see "not found" errors about gestures, remove the old options.

2. **Waybar uses GTK CSS, NOT web CSS.** These DO NOT WORK:
   - `@keyframes` → use `transition-property` + `transition-duration` instead
   - `linear-gradient()` → use solid `background-color` with alpha
   - `box-shadow` → use Hyprland's native shadow config instead
   - `backdrop-filter` → use Hyprland layer blur rules instead

3. **Two Waybar instances** run simultaneously:
   - Default: top bar (uses `~/.config/waybar/config` + `style.css`)
   - Dock: bottom bar (uses `dock-config` + `dock-style.css`, launched with `-c` and `-s` flags)

4. **Cava visualizer** uses a FIFO pipe architecture:
   - `cava` writes raw ASCII (0-7 per bar) to `/tmp/cava.fifo`
   - `cava_waybar.sh` reads the FIFO and converts to Unicode block characters
   - Waybar calls the script as a `custom/cava` module
   - Note: Waybar's native `cava` module may not have pipewire support on Fedora — the custom script approach bypasses this.

5. **cliphist** is not in Fedora repos — must be installed as a binary from GitHub releases.

6. **KDE Wallet (`kwalletd6`)** may auto-start on Fedora KDE spin even under Hyprland. Disable it by creating `~/.config/autostart/pam_kwallet_init.desktop` with `Hidden=true`.

7. **hyprpaper** only runs once via `exec-once`. If you kill it during debugging, you must manually restart it — Hyprland won't re-exec it on config reload.

---

## 📄 License

MIT — do whatever you want with it.

---

*Built with love, frustration, and way too many waybar restarts. 🖤*
