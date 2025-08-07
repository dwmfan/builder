# variable.sh

# --- Variable --- #

github="https://github.com/dwmfan"

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

PACMAN_PACKAGES=(
    "git"
    "go"
    "less"
    "btop"
    "xdotool" # Keyboard shortcut
    "nvidia"
    "nvidia-settings"
    "xcompmgr" # Transparency
    "feh" # Wallpaper
    "xorg-xrandr" # Resolution
    "python-pywal" # Color scheme
    "flameshot"  # Screenshot tool
    "easyeffects"
    "lsp-plugins"
    "libxft"
    "libxinerama"
    "ttf-hack"
    "ttf-font-awesome"
    "pcmanfm"
    "keepassxc"
    "rclone"
    "veracrypt"
    "gnome-boxes"
    "zsh"
)

AUR_PACKAGES=(
    "brave-bin"
    "cursor-bin"
    "mullvad-vpn-bin"
    "simplescreenrecorder"
    "ttf-meslo" # Font for vscode
)

SUCKLESS_REPOS=(
    "dwm"
    "st"
    "dmenu"
    "dwmblocks"
)


DIRECTORIES=(
    "$HOME/.local/src"
    "$HOME/.local/bin"
    "$HOME/Wallpaper"
)