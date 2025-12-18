#!/usr/bin/env bash

# ===================================================================
# Neovim Configuration Installation Script
# Modern LSP-based setup
# Supports macOS and Linux (Debian/Ubuntu, Fedora, Arch)
# ===================================================================

set -e

echo "🚀 Neovim Configuration Installer"
echo "=================================="
echo ""

# ===================================================================
# OS Detection
# ===================================================================
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macos"
    PKG_MANAGER="brew"
elif [[ -f /etc/debian_version ]]; then
    OS="debian"
    PKG_MANAGER="apt"
elif [[ -f /etc/fedora-release ]]; then
    OS="fedora"
    PKG_MANAGER="dnf"
elif [[ -f /etc/arch-release ]]; then
    OS="arch"
    PKG_MANAGER="pacman"
else
    echo "⚠️  Unsupported OS. Please install dependencies manually."
    OS="unknown"
fi

echo "📦 Detected OS: $OS"
echo ""

# ===================================================================
# Utility Functions
# ===================================================================
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# ===================================================================
# Installation Functions
# ===================================================================

install_neovim() {
    if command_exists nvim; then
        echo "✅ Neovim already installed"
        nvim --version | head -1
    else
        echo "📥 Installing Neovim..."
        case $PKG_MANAGER in
            brew)
                brew install neovim
                ;;
            apt)
                sudo apt update
                sudo apt install -y neovim
                ;;
            dnf)
                sudo dnf install -y neovim
                ;;
            pacman)
                sudo pacman -S --noconfirm neovim
                ;;
        esac
        echo "✅ Neovim installed"
    fi
}

install_git() {
    if command_exists git; then
        echo "✅ Git already installed"
        git --version
    else
        echo "📥 Installing Git..."
        case $PKG_MANAGER in
            brew)
                brew install git
                ;;
            apt)
                sudo apt install -y git
                ;;
            dnf)
                sudo dnf install -y git
                ;;
            pacman)
                sudo pacman -S --noconfirm git
                ;;
        esac
        echo "✅ Git installed"
    fi
}

install_ag() {
    if command_exists ag; then
        echo "✅ The Silver Searcher (ag) already installed"
    else
        echo "📥 Installing The Silver Searcher (ag)..."
        case $PKG_MANAGER in
            brew)
                brew install the_silver_searcher
                ;;
            apt)
                sudo apt install -y silversearcher-ag
                ;;
            dnf)
                sudo dnf install -y the_silver_searcher
                ;;
            pacman)
                sudo pacman -S --noconfirm the_silver_searcher
                ;;
        esac
        echo "✅ The Silver Searcher installed"
    fi
}

install_fzf() {
    if command_exists fzf; then
        echo "✅ FZF already installed"
    else
        echo "📥 Installing FZF..."
        case $PKG_MANAGER in
            brew)
                brew install fzf
                ;;
            apt)
                sudo apt install -y fzf
                ;;
            dnf)
                sudo dnf install -y fzf
                ;;
            pacman)
                sudo pacman -S --noconfirm fzf
                ;;
        esac
        echo "✅ FZF installed"
    fi
}

install_tmux() {
    if command_exists tmux; then
        echo "✅ Tmux already installed"
        tmux -V
    else
        echo "📥 Installing Tmux..."
        case $PKG_MANAGER in
            brew)
                brew install tmux
                ;;
            apt)
                sudo apt install -y tmux
                ;;
            dnf)
                sudo dnf install -y tmux
                ;;
            pacman)
                sudo pacman -S --noconfirm tmux
                ;;
        esac
        echo "✅ Tmux installed"
    fi
}

install_xclip() {
    # xclip is needed for tmux system clipboard integration (Linux only)
    if [[ "$OS" == "macos" ]]; then
        echo "✅ macOS uses pbcopy (built-in)"
        return
    fi

    if command_exists xclip; then
        echo "✅ xclip already installed"
    else
        echo "📥 Installing xclip for clipboard support..."
        case $PKG_MANAGER in
            apt)
                sudo apt install -y xclip
                ;;
            dnf)
                sudo dnf install -y xclip
                ;;
            pacman)
                sudo pacman -S --noconfirm xclip
                ;;
        esac
        echo "✅ xclip installed"
    fi
}

install_nodejs() {
    # Node.js is needed for some formatters (prettier) and language servers
    if command_exists node; then
        echo "✅ Node.js already installed"
        node --version
    else
        echo "📥 Installing Node.js..."
        case $PKG_MANAGER in
            brew)
                brew install node
                ;;
            apt)
                curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
                sudo apt install -y nodejs
                ;;
            dnf)
                sudo dnf install -y nodejs
                ;;
            pacman)
                sudo pacman -S --noconfirm nodejs npm
                ;;
        esac
        echo "✅ Node.js installed"
    fi
}

install_python() {
    # Python is needed for some formatters and linters
    if command_exists python3; then
        echo "✅ Python already installed"
        python3 --version
    else
        echo "📥 Installing Python..."
        case $PKG_MANAGER in
            brew)
                brew install python3
                ;;
            apt)
                sudo apt install -y python3 python3-pip
                ;;
            dnf)
                sudo dnf install -y python3 python3-pip
                ;;
            pacman)
                sudo pacman -S --noconfirm python python-pip
                ;;
        esac
        echo "✅ Python installed"
    fi
}

install_lsp_servers() {
    echo ""
    echo "📚 Installing LSP Servers..."

    # Install TypeScript/JavaScript LSP and tools
    if command_exists npm; then
        echo "📥 Installing TypeScript LSP server..."
        npm install -g typescript-language-server typescript
        echo "✅ typescript-language-server installed"

        echo "📥 Installing JSON/ESLint LSP servers..."
        npm install -g vscode-langservers-extracted
        echo "✅ vscode-langservers-extracted installed (provides jsonls, eslint, html, css LSP)"

        echo "📥 Installing formatters/linters..."
        npm install -g prettier eslint_d
        echo "✅ prettier and eslint_d installed"
    else
        echo "⚠️  npm not found. Skipping Node.js-based LSP servers."
    fi

    # Install Lua LSP server
    case $PKG_MANAGER in
        brew)
            if command_exists brew; then
                echo "📥 Installing Lua LSP server..."
                brew install lua-language-server
                echo "✅ lua-language-server installed"
            fi
            ;;
        apt)
            echo "📥 Installing Lua LSP server..."
            sudo apt install -y lua-language-server || echo "⚠️  lua-language-server not in repos, install manually if needed"
            ;;
        dnf)
            echo "📥 Installing Lua LSP server..."
            sudo dnf install -y lua-language-server || echo "⚠️  lua-language-server not in repos, install manually if needed"
            ;;
        pacman)
            echo "📥 Installing Lua LSP server..."
            sudo pacman -S --noconfirm lua-language-server || echo "⚠️  lua-language-server not in repos, install manually if needed"
            ;;
    esac

    # Install Python formatters/linters
    if command_exists pip3; then
        echo "📥 Installing Python formatters/linters..."
        pip3 install --user black isort pylint
        echo "✅ black, isort, pylint installed"
    fi

    # Install Go language server (gopls)
    if command_exists go; then
        echo "📥 Installing gopls..."
        go install golang.org/x/tools/gopls@latest
        echo "✅ gopls installed"
    else
        echo "⚠️  Go not found. Skipping gopls."
    fi
}

setup_tpm() {
    # Install Tmux Plugin Manager (TPM)
    TPM_DIR="$HOME/.tmux/plugins/tpm"
    if [ -d "$TPM_DIR" ]; then
        echo "✅ TPM already installed"
    else
        echo "📥 Installing Tmux Plugin Manager (TPM)..."
        git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
        echo "✅ TPM installed"
    fi
}

# ===================================================================
# Main Installation
# ===================================================================
main() {
    echo "Installing dependencies..."
    echo ""

    # Core tools
    install_git
    install_neovim
    install_nodejs
    install_python
    install_ag
    install_fzf
    install_tmux
    install_xclip

    # LSP servers and language tools
    install_lsp_servers

    # Tmux plugin manager
    setup_tpm

    echo ""
    echo "📁 Setting up configuration..."

    # Create directories
    mkdir -p ~/.config/nvim
    mkdir -p ~/.config/nvim/sessions

    # Get script directory
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

    # ===================================================================
    # Create Symlinks
    # ===================================================================

    # Neovim config files
    if [ ! -L ~/.config/nvim/init.vim ]; then
        echo "Creating symlink for init.vim..."
        ln -sf "$SCRIPT_DIR/init.vim" ~/.config/nvim/init.vim
    fi

    if [ ! -L ~/.config/nvim/plugins.vim ]; then
        echo "Creating symlink for plugins.vim..."
        ln -sf "$SCRIPT_DIR/plugins.vim" ~/.config/nvim/plugins.vim
    fi

    if [ ! -L ~/.config/nvim/lua ]; then
        echo "Creating symlink for lua directory..."
        ln -sf "$SCRIPT_DIR/lua" ~/.config/nvim/lua
    fi

    # Tmux config
    if [ ! -L ~/.tmux.conf ]; then
        echo "Creating symlink for tmux.conf..."
        ln -sf "$SCRIPT_DIR/tmux.conf" ~/.tmux.conf
    fi

    echo ""
    echo "🎉 Installation complete!"
    echo ""
    echo "📝 Next steps:"
    echo ""
    echo "1. Open Neovim:"
    echo "   nvim"
    echo ""
    echo "2. Install plugins (in Neovim):"
    echo "   :PlugInstall"
    echo ""
    echo "3. Tree-sitter parsers will auto-install when you open files"
    echo "   Or manually install: :TSInstall javascript typescript tsx lua etc"
    echo ""
    echo "4. Start Tmux and install plugins:"
    echo "   tmux"
    echo "   Press: Ctrl-a + I (capital i) to install Tmux plugins"
    echo ""
    echo "✅ LSP servers installed globally:"
    echo "   - TypeScript/JavaScript: typescript-language-server"
    echo "   - JSON/HTML/CSS/ESLint: vscode-langservers-extracted"
    echo "   - Lua: lua-language-server"
    echo "   - Go: gopls (if Go is installed)"
    echo ""
    echo "🎨 Features enabled:"
    echo "   - Tree-sitter syntax highlighting (Neovim 0.11+ native)"
    echo "   - Native LSP (no Mason, simplified config)"
    echo "   - Auto-pairing with nvim-autopairs"
    echo "   - FZF fuzzy finder (Space+f)"
    echo "   - Formatting with conform.nvim"
    echo "   - Linting with nvim-lint"
    echo ""
    echo "🎨 Current theme: onedark"
    echo "   To switch to tender theme, edit init.vim and change 'colorscheme onedark' to 'colorscheme tender'"
    echo ""
}

# Run main installation
main
