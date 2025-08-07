#!/bin/bash

source variable.sh

# --- Utils --- #

function success {
  echo -e "${GREEN}[ + ] - $1${NC}"
  successes+=("$1")
}

function error {
  echo -e "${RED}[ - ] - $1${NC}"
  errors+=("$1")
  echo "Press Enter to continue..."
  read
}

# --- Package --- #

install_pacman_packages() {
    for package in "${PACMAN_PACKAGES[@]}"; do
        if sudo pacman -S --noconfirm "$package"; then
            success "Installed: $package"
        else
            error "Failed to install: $package"
        fi
    done
}

install_aur_packages() {
    for package in "${AUR_PACKAGES[@]}"; do
        if [[ "$package" == "simplescreenrecorder" ]]; then
            if CMAKE_POLICY_VERSION_MINIMUM=3.5 yay -S --noconfirm "$package"; then
                success "Installed: $package"
            else
                error "Failed to install: $package"
            fi
        else
            if yay -S --noconfirm "$package"; then
                success "Installed: $package"
            else
                error "Failed to install: $package"
            fi
        fi  
    done
}

# --- Suckless --- #

install_suckless() {
    local repos=("$@")  
    for repo in "${repos[@]}"; do
        if git clone "$github/$repo" "$HOME/.local/src/$repo" && cd "$HOME/.local/src/$repo" && sudo make clean install && cd "$HOME/"; then
            success "Installed: $repo"
        else
            error "Failed to install: $repo"
        fi
    done
}

# --- Aur --- #

install_aur() {
    if git clone https://aur.archlinux.org/yay.git "$HOME/.local/src/yay" && cd "$HOME/.local/src/yay" && makepkg -si --noconfirm && cd "$HOME/"; then
        success "Installed: yay"
    else
        error "Failed to install: yay"
    fi
}

# --- Xinit --- #

install_xinit() {
    if git clone "$github/xinitrc" /tmp/xinitrc && mv /tmp/xinitrc/.xinitrc "$HOME/" && rm -rf /tmp/xinitrc; then
        success "Installed: xinitrc"
    else
        error "Failed to install: xinitrc"
    fi
}

# --- Zsh --- #

install_zsh_basic() {
    if sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" && rm "$HOME/.zshrc"; then
        success "Installed: zsh basic"
    else
        error "Failed to install: zsh basic"
    fi
}

install_zsh_plugins() {
    if git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"; then
        success "Installed: zsh-syntax-highlighting"
    else
        error "Failed to install: zsh-syntax-highlighting"
    fi

    if git clone "$github/alanpeabody" /tmp/alanpeabody; then
        mv /tmp/alanpeabody/alanpeabody.zsh-theme "$HOME/.oh-my-zsh/themes/"
        rm -rf /tmp/alanpeabody
        success "Installed: alanpeabody.zsh-theme"
    else
        error "Failed to install: alanpeabody.zsh-theme"
    fi

    if git clone "$github/zshrc" /tmp/zshrc; then
        mv /tmp/zshrc/.zshrc "$HOME"
        rm -rf /tmp/zshrc
        success "Installed: zshrc config"
    else
        error "Failed to install: zshrc config"
    fi
}

install_zsh() {
    install_zsh_basic
    install_zsh_plugins
}


# --- Utils --- #

install_bin() {
    if git clone "$github/bin" "$HOME/.local/bin"; then
        chmod +x "$HOME/.local/bin/*"
        success "Installed: bin"
    else
        error "Failed to install: bin"
    fi
}

install_wallpaper() {
    if git clone "$github/wallpaper" "$HOME/Wallpaper"; then
        success "Installed: wallpaper"
    else
        error "Failed to install: wallpaper"
    fi

    setwallpaper
}

create_dir() {
    for dir in "${DIRECTORIES[@]}"; do
        if [ ! -d "$dir" ]; then
            mkdir -p "$dir"
            success "Created: $dir"
        else
            error "Directory already exists: $dir"
        fi
    done
}