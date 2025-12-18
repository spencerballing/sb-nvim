#!/usr/bin/env bash

# ===================================================================
# Neovim Configuration Uninstaller
# Removes all configuration files, symlinks, and plugins
# ===================================================================

set -e

echo "🗑️  Neovim Configuration Uninstaller"
echo "===================================="
echo ""
echo "⚠️  WARNING: This will remove:"
echo "   - All Neovim configuration files (~/.config/nvim/)"
echo "   - All Neovim plugins (~/.local/share/nvim/)"
echo "   - Tmux configuration symlink (~/.tmux.conf)"
echo "   - Global npm packages (LSP servers, formatters, linters)"
echo ""
read -p "Are you sure you want to continue? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Uninstall cancelled."
    exit 0
fi

echo ""
echo "🧹 Removing Neovim configuration..."

# ===================================================================
# Remove Neovim Configuration Symlinks
# ===================================================================

if [ -L ~/.config/nvim/init.vim ]; then
    echo "Removing init.vim symlink..."
    rm ~/.config/nvim/init.vim
fi

if [ -L ~/.config/nvim/plugins.vim ]; then
    echo "Removing plugins.vim symlink..."
    rm ~/.config/nvim/plugins.vim
fi

if [ -L ~/.config/nvim/lua ]; then
    echo "Removing lua directory symlink..."
    rm ~/.config/nvim/lua
fi

if [ -L ~/.config/nvim/coc-settings.json ]; then
    echo "Removing old coc-settings.json symlink..."
    rm ~/.config/nvim/coc-settings.json
fi

# ===================================================================
# Remove Neovim Data Directory (plugins, parsers, etc.)
# ===================================================================

if [ -d ~/.local/share/nvim ]; then
    echo "Removing Neovim data directory (plugins, Tree-sitter parsers, etc.)..."
    rm -rf ~/.local/share/nvim
fi

if [ -d ~/.cache/nvim ]; then
    echo "Removing Neovim cache..."
    rm -rf ~/.cache/nvim
fi

# ===================================================================
# Remove vim-plug
# ===================================================================

if [ -f ~/.config/nvim/autoload/plug.vim ]; then
    echo "Removing vim-plug..."
    rm -rf ~/.config/nvim/autoload
fi

# ===================================================================
# Remove Session Files
# ===================================================================

if [ -d ~/.config/nvim/sessions ]; then
    echo "Removing session files..."
    rm -rf ~/.config/nvim/sessions
fi

# ===================================================================
# Remove Tmux Configuration Symlink
# ===================================================================

if [ -L ~/.tmux.conf ]; then
    echo "Removing tmux.conf symlink..."
    rm ~/.tmux.conf
fi

# ===================================================================
# Remove Global npm Packages (LSP servers, formatters, linters)
# ===================================================================

echo ""
read -p "Remove global npm packages (LSP servers, formatters)? (y/N) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    if command -v npm >/dev/null 2>&1; then
        echo "Removing global npm packages..."

        # LSP servers
        npm uninstall -g typescript-language-server 2>/dev/null || true
        npm uninstall -g vscode-langservers-extracted 2>/dev/null || true

        # Formatters/Linters
        npm uninstall -g prettier 2>/dev/null || true
        npm uninstall -g eslint_d 2>/dev/null || true

        echo "✅ Global npm packages removed"
    else
        echo "⚠️  npm not found, skipping npm package removal"
    fi
else
    echo "Skipping npm package removal"
fi

# ===================================================================
# Clean up empty directories
# ===================================================================

if [ -d ~/.config/nvim ] && [ -z "$(ls -A ~/.config/nvim)" ]; then
    echo "Removing empty ~/.config/nvim directory..."
    rmdir ~/.config/nvim
fi

echo ""
echo "✅ Uninstall complete!"
echo ""
echo "📝 What was removed:"
echo "   ✅ Neovim configuration symlinks"
echo "   ✅ Neovim plugins and data (~/.local/share/nvim/)"
echo "   ✅ Neovim cache (~/.cache/nvim/)"
echo "   ✅ vim-plug (~/.config/nvim/autoload/)"
echo "   ✅ Tmux configuration symlink"
echo "   ✅ Global npm packages (if selected)"
echo ""
echo "📁 Source files preserved:"
echo "   ~/.config/nvim-config/ (this repository)"
echo ""
echo "🔄 To reinstall, run:"
echo "   cd ~/.config/nvim-config"
echo "   ./install.sh"
echo ""
