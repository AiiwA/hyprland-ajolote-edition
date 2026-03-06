#!/bin/bash
# ╔══════════════════════════════════════════════════════════════╗
# ║     Hyprland macOS Rice — Installer for Fedora 43          ║
# ║     by AwiwA                                               ║
# ╚══════════════════════════════════════════════════════════════╝

set -e

echo "══════════════════════════════════════════════"
echo "  Hyprland macOS Rice — Installer"
echo "══════════════════════════════════════════════"
echo ""

# ── 1. Install packages ──
echo "[1/6] Installing packages..."
sudo dnf install -y \
  waybar wofi hyprpaper kitty cava playerctl btop \
  grim slurp wl-clipboard brightnessctl \
  network-manager-applet pavucontrol \
  SwayNotificationCenter nwg-look \
  pipewire pipewire-pulseaudio wireplumber \
  --skip-unavailable

# ── 2. Install cliphist ──
echo ""
echo "[2/6] Installing cliphist..."
if ! command -v cliphist &> /dev/null; then
  sudo curl -L "https://github.com/sentriz/cliphist/releases/download/v0.7.0/v0.7.0-linux-amd64" \
    -o /usr/local/bin/cliphist
  sudo chmod +x /usr/local/bin/cliphist
  echo "  cliphist installed."
else
  echo "  cliphist already installed."
fi

# ── 3. Install JetBrainsMono Nerd Font ──
echo ""
echo "[3/6] Installing JetBrainsMono Nerd Font..."
if ! fc-list | grep -qi "JetBrainsMono Nerd"; then
  mkdir -p ~/.local/share/fonts
  TMPDIR=$(mktemp -d)
  curl -L "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz" \
    -o "$TMPDIR/JetBrainsMono.tar.xz"
  tar -xf "$TMPDIR/JetBrainsMono.tar.xz" -C ~/.local/share/fonts/
  fc-cache -fv > /dev/null 2>&1
  rm -rf "$TMPDIR"
  echo "  Font installed."
else
  echo "  Font already installed."
fi

# ── 4. Copy configs ──
echo ""
echo "[4/6] Copying config files..."
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p ~/.config/hypr/scripts
mkdir -p ~/.config/waybar
mkdir -p ~/.config/wofi
mkdir -p ~/.config/cava

cp "$SCRIPT_DIR/hypr/hyprland.conf"       ~/.config/hypr/
cp "$SCRIPT_DIR/hypr/hyprpaper.conf"       ~/.config/hypr/
cp "$SCRIPT_DIR/hypr/scripts/powermenu.sh" ~/.config/hypr/scripts/
cp "$SCRIPT_DIR/waybar/config"             ~/.config/waybar/
cp "$SCRIPT_DIR/waybar/style.css"          ~/.config/waybar/
cp "$SCRIPT_DIR/waybar/dock-config"        ~/.config/waybar/
cp "$SCRIPT_DIR/waybar/dock-style.css"     ~/.config/waybar/
cp "$SCRIPT_DIR/wofi/config"               ~/.config/wofi/
cp "$SCRIPT_DIR/wofi/style.css"            ~/.config/wofi/
cp "$SCRIPT_DIR/cava/config"               ~/.config/cava/
cp "$SCRIPT_DIR/cava/cava_waybar.sh"       ~/.config/cava/

chmod +x ~/.config/hypr/scripts/powermenu.sh
chmod +x ~/.config/cava/cava_waybar.sh

echo "  Configs copied."

# ── 5. Setup wallpaper directory ──
echo ""
echo "[5/6] Setting up wallpaper..."
mkdir -p ~/Pictures/wallpapers
if [ ! -f ~/Pictures/wallpapers/"Night monochrome.jpg" ]; then
  echo "  ⚠  No wallpaper found at ~/Pictures/wallpapers/Night monochrome.jpg"
  echo "     Place your wallpaper there, or edit ~/.config/hypr/hyprpaper.conf"
else
  echo "  Wallpaper found."
fi

# ── 6. Disable KDE Wallet if present ──
echo ""
echo "[6/6] Disabling KDE Wallet autostart..."
if [ -f /etc/xdg/autostart/pam_kwallet_init.desktop ]; then
  mkdir -p ~/.config/autostart
  cp /etc/xdg/autostart/pam_kwallet_init.desktop ~/.config/autostart/
  if ! grep -q "Hidden=true" ~/.config/autostart/pam_kwallet_init.desktop; then
    echo "Hidden=true" >> ~/.config/autostart/pam_kwallet_init.desktop
  fi
  echo "  KDE Wallet autostart disabled."
else
  echo "  KDE Wallet not found, skipping."
fi

echo ""
echo "══════════════════════════════════════════════"
echo "  ✓ Installation complete!"
echo ""
echo "  Log out and select 'Hyprland' as your"
echo "  session to start using the rice."
echo "══════════════════════════════════════════════"
