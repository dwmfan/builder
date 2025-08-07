#!/bin/bash

create_directories() {
    echo -e "${GREEN}Step 1: Creating directories${NC}"
    create_dir
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}

install_pacman_packages_step() {
    echo -e "${GREEN}Step 2: Installing pacman packages${NC}"
    install_pacman_packages
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}

install_aur_step() {
    echo -e "${GREEN}Step 3: Installing AUR (yay)${NC}"
    install_aur
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}

install_aur_packages_step() {
    echo -e "${GREEN}Step 4: Installing AUR packages${NC}"
    install_aur_packages
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}

install_suckless_dwm_st() {
    echo -e "${GREEN}Step 5: Installing dwm and st${NC}"
    install_suckless "dwm" "st"
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}

install_xinit_step() {
    echo -e "${GREEN}Step 6: Installing xinit${NC}"
    install_xinit
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}

install_bin_step() {
    echo -e "${GREEN}Step 7: Installing bin${NC}"
    install_bin
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}

install_zsh_basic_step() {
    echo -e "${GREEN}Step 8: Installing zsh (base)${NC}"
    install_zsh_basic
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}

install_zsh_plugins_step() {
    echo -e "${GREEN}Step 9: Configuring zsh (plugins and theme)${NC}"
    install_zsh_plugins
    echo -e "${GREEN}Zsh plugins installation completed!${NC}"
    echo -e "${YELLOW}A restart is recommended to activate the new zsh plugins.${NC}"
    echo -e "${GREEN}Do you want to restart now? (y/n): ${NC}"
    read -r reboot_choice
    if [[ "$reboot_choice" =~ ^[Yy]$ ]]; then
        echo -e "${GREEN}Restarting in 5 seconds...${NC}"
        sleep 5
        sudo reboot
    else
        echo -e "${GREEN}Press Enter to continue...${NC}"
        read
        main_menu
    fi
}

switch_to_zsh_step() {
    echo -e "${GREEN}Step 10: Switching to zsh${NC}"
    echo -e "${GREEN}Changing default shell to zsh...${NC}"
    if chsh -s $(which zsh); then
        success "Shell changed to zsh"
    else
        error "Failed to change shell to zsh"
    fi
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}

install_wallpaper_step() {
    echo -e "${GREEN}Step 11: Installing wallpapers${NC}"
    install_wallpaper
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}

install_suckless_dmenu_dwmblocks() {
    echo -e "${GREEN}Step 12: Installing dmenu and dwmblocks${NC}"
    install_suckless "dmenu" "dwmblocks"
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}


# Function to display summary
show_summary() {
    echo -e "${GREEN}========================================${NC}"
    echo -e "${GREEN}           GLOBAL SUMMARY               ${NC}"
    echo -e "${GREEN}========================================${NC}"
    echo
    
    if [[ ${#successes[@]} -gt 0 ]]; then
        echo -e "${GREEN}SUCCESSES (${#successes[@]}):${NC}"
        for success in "${successes[@]}"; do
            echo -e "${GREEN}  ✓ $success${NC}"
        done
        echo
    fi
    
    if [[ ${#errors[@]} -gt 0 ]]; then
        echo -e "${RED}ERRORS (${#errors[@]}):${NC}"
        for error in "${errors[@]}"; do
            echo -e "${RED}  ✗ $error${NC}"
        done
        echo
    fi
    
    if [[ ${#errors[@]} -eq 0 ]]; then
        echo -e "${GREEN}All installations succeeded! 🎉${NC}"
    else
        echo -e "${RED}Some installations failed. Check the errors above.${NC}"
    fi
    
    echo -e "${GREEN}Press Enter to continue...${NC}"
    read
    main_menu
}