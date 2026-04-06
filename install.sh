#!/bin/bash

# color format setting
BOLD=$(tput bold)
NORMAL=$(tput sgr0)
RED=$(tput setaf 1)
GREEN=$(tput setaf 2)
YELLOW=$(tput setaf 3)

# robust path resolution
REPOPATH="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/src"

SET_FILE() {
    local filename="$1"
    local target="$HOME/$filename"
    local source="$REPOPATH/$filename"

    # Check if target already exists or is already a symlink
    if [ -e "$target" ] || [ -L "$target" ]; then
        echo "${YELLOW}Warning: $filename already exists in $HOME${NORMAL}"
        read -p "Enter [Y/y] to replace with symlink, [B/b] to backup, or [N/n] to skip? [Y/b/n]: " opt
        case "$opt" in
            [Yy]*|"") # Default to replacing if they just press Enter
                echo "${RED}Removing existing $filename${NORMAL}"
                rm -rf "$target"
                ;;
            [Bb]*)
                echo "${GREEN}Backing up $filename to $filename.old${NORMAL}"
                mv "$target" "$target.old"
                ;;
            *)
                echo "${GREEN}Skipping $filename${NORMAL}"
                return
                ;;
        esac
    fi

    echo "Symlinking $filename..."
    ln -sf "$source" "$target"
    if [ $? -ne 0 ]; then
        echo "${RED}ERROR: Cannot symlink $filename${NORMAL}"
    fi
}

INSTALL() {
    # Safe globbing instead of parsing 'ls'
    for file in "$1"/.[!.]*; do
        if [ -f "$file" ]; then
            SET_FILE "$(basename "$file")"
        fi
    done
}

echo "${BOLD}1. Installing dotfiles...${NORMAL}"
INSTALL "$REPOPATH"

echo "${BOLD}2. Setting up Vim plugins...${NORMAL}"
if [ ! -f ~/.vim/autoload/plug.vim ]; then
    echo "Downloading vim-plug..."
    curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
        https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi
# Run PlugInstall automatically
vim +PlugInstall +qall

echo "${BOLD}3. Checking Miniforge...${NORMAL}"
if [ ! -d ~/miniforge3 ]; then
    read -p "Do you want to install Miniforge (conda-forge)? [Y/n]: " opt
    if [[ "$opt" =~ ^[Yy]?$ ]]; then
        wget https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Linux-x86_64.sh -O /tmp/miniforge.sh
        bash /tmp/miniforge.sh
        rm /tmp/miniforge.sh
    fi
else
    echo "${GREEN}Miniforge is already installed.${NORMAL}"
fi

echo "${BOLD}4. Checking uv (Python package manager)...${NORMAL}"
if ! command -v uv &> /dev/null && [ ! -f ~/.cargo/bin/uv ]; then
    read -p "Do you want to install 'uv'? [Y/n]: " opt
    if [[ "$opt" =~ ^[Yy]?$ ]]; then
        curl -LsSf https://astral.sh/uv/install.sh | sh
        
        read -p "Do you want to create a global Python environment with uv? [Y/n]: " env_opt
        if [[ "$env_opt" =~ ^[Yy]?$ ]]; then
            ~/.cargo/bin/uv venv ~/.venv-global
            echo "${GREEN}Created global env at ~/.venv-global${NORMAL}"
            echo "You can activate it anytime with: source ~/.venv-global/bin/activate"
        fi
    fi
else
    echo "${GREEN}uv is already installed.${NORMAL}"
fi

echo "${BOLD}${GREEN}Installation is complete!${NORMAL}"
echo "Please restart your shell or run 'source ~/.bashrc' to apply changes."