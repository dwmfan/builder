#!/bin/bash

source function.sh
source helper.sh
source variable.sh

# Arrays to store results
successes=()
errors=()

# Function to display the main menu
main_menu() {
    clear
    echo -e "${GREEN}========================================${NC}"
    echo -e "${GREEN}     ARCH LINUX INSTALLATION SCRIPT    ${NC}"
    echo -e "${GREEN}========================================${NC}"
    echo
    echo -e "${GREEN}Choose a step to execute:${NC}"
    echo -e "  1. Create directories"
    echo -e "  2. Install pacman packages"
    echo -e "  3. Install AUR (yay)"
    echo -e "  4. Install AUR packages"
    echo -e "  5. Install suckless: dwm, st"
    echo -e "  6. Install xinit"
    echo -e "  7. Install bin"
    echo -e "  8. Install zsh (base)"
    echo -e "  9. Configure zsh (plugins and theme)"
    echo -e "  10. Install wallpaper"
    echo -e "  11. Install suckless: dmenu, dwmblocks"
    echo -e "  a. Execute all steps"
    echo -e "  s. Show summary"
    echo -e "  q. Quit"
    echo
    echo -n -e "${GREEN}Your choice (0-12/a/s/q): ${NC}"
    read -r choice
    
    case $choice in
        1)
            create_directories
            ;;
        2)
            install_pacman_packages_step
            ;;
        3)
            install_aur_step
            ;;
        4)
            install_aur_packages_step
            ;;
        5)
            install_suckless_dwm_st
            ;;
        6)
            install_xinit_step
            ;;
        7)
            install_bin_step
            ;;
        8)
            install_zsh_basic_step
            ;;
        9)
            install_zsh_plugins_step
            ;;
        10)
            install_wallpaper_step
            ;;
        11)
            install_suckless_dmenu_dwmblocks
            ;;
        s|S)
            show_summary
            ;;
        q|Q)
            echo -e "${GREEN}Goodbye!${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}Invalid choice. Press Enter to continue...${NC}"
            read
            main_menu
            ;;
    esac
}

main_menu
