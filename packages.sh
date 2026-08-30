#!/bin/bash

# Exit immediately if a command exits with a non-zero status.
set -e

# 1. Update system & install core build tools
echo "Updating system and installing base build requirements..."
sudo pacman -Syu --needed --noconfirm base-devel git

# 2. Installing AMD graphics & video acceleration drivers
echo "Installing AMD graphics drivers..."
sudo pacman -S --needed --noconfirm \
    mesa \
    vulkan-radeon \
    lib32-vulkan-radeon \
    libva-mesa-driver \
    libva-utils \
    lib32-mesa

# 3. Ensure an AUR helper (paru) is installed
if ! command -v paru &> /dev/null; then
    echo "Installing paru AUR helper from source..."
    sudo pacman -S --needed --noconfirm rust cargo
    TEMP_DIR=$(mktemp -d)
    git clone https://aur.archlinux.org/paru.git "$TEMP_DIR/paru"
    (cd "$TEMP_DIR/paru" && makepkg -si --noconfirm)
    rm -rf "$TEMP_DIR"
fi

# 4. Install official repository packages
echo "Installing official packages (pacman)..."
sudo pacman -S --needed --noconfirm \
    alacritty \
    audacity \
    bat \
    blender \
    btop \
    code \
    deno \
    discord \
    dunst \
    eza \
    fastfetch \
    flatpak \
    gimp \
    github-cli \
    godot \
    hyprland \
    hyprpaper \
    hyprpolkitagent \
    lazygit \
    libnewt \
    neovim \
    nnn \
    obs-studio \
    otf-monaspace-nerd \
    pandoc-cli \
    pcmanfm \
    qbittorrent \
    qt5-wayland \
    qt6-wayland \
    radeontop \
    rocm-smi-lib \
    rofi-wayland \
    snes9x \
    steam \
    ttf-mona-sans \
    uv \
    uwsm \
    vlc \
    waybar \
    xdg-desktop-portal-gtk \
    xdg-desktop-portal-hyprland \
    zed \
    zoxide \
    zsh

# 5. Install AUR packages
echo "Installing AUR packages (paru)..."
paru -S --needed --noconfirm \
    buku \
    hyprls \
    protontricks \
    protonup-qt

echo "Script completed without errors."
