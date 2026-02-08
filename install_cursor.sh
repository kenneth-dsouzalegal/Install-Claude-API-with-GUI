#!/bin/bash
# Cursor IDE Installation Script for Linux
# For macOS/Windows, visit https://cursor.sh

set -e

echo "================================"
echo "Cursor IDE Installation Script"
echo "================================"
echo ""

# Detect OS
OS="$(uname -s)"
ARCH="$(uname -m)"

echo "Detected OS: $OS"
echo "Detected Architecture: $ARCH"
echo ""

if [[ "$OS" == "Linux" ]]; then
    echo "Installing Cursor for Linux..."

    # Create installation directory
    INSTALL_DIR="$HOME/.local/bin"
    mkdir -p "$INSTALL_DIR"

    # Download Cursor AppImage
    echo "Downloading Cursor AppImage..."
    if command -v wget &> /dev/null; then
        wget -O "$INSTALL_DIR/cursor.AppImage" "https://downloader.cursor.sh/linux/appImage/x64"
    elif command -v curl &> /dev/null; then
        curl -L -o "$INSTALL_DIR/cursor.AppImage" "https://downloader.cursor.sh/linux/appImage/x64"
    else
        echo "Error: Neither wget nor curl is available. Please install one of them."
        exit 1
    fi

    # Make executable
    chmod +x "$INSTALL_DIR/cursor.AppImage"

    echo ""
    echo "✓ Cursor installed successfully!"
    echo "Location: $INSTALL_DIR/cursor.AppImage"
    echo ""
    echo "To run Cursor, execute:"
    echo "  $INSTALL_DIR/cursor.AppImage"
    echo ""
    echo "Optional: Create a symlink for easy access:"
    echo "  ln -s $INSTALL_DIR/cursor.AppImage $INSTALL_DIR/cursor"
    echo "  (Then you can run: cursor)"
    echo ""

    # Ask if user wants to create symlink
    read -p "Create symlink now? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        ln -sf "$INSTALL_DIR/cursor.AppImage" "$INSTALL_DIR/cursor"
        echo "✓ Symlink created: $INSTALL_DIR/cursor"

        # Check if directory is in PATH
        if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
            echo ""
            echo "Note: $INSTALL_DIR is not in your PATH."
            echo "Add this line to your ~/.bashrc or ~/.zshrc:"
            echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
        fi
    fi

elif [[ "$OS" == "Darwin" ]]; then
    echo "For macOS:"
    echo "1. Visit https://cursor.sh"
    echo "2. Download the macOS DMG"
    echo "3. Open the DMG and drag Cursor to /Applications"
    echo ""
    echo "Or use Homebrew:"
    echo "  brew install --cask cursor"

else
    echo "Unsupported OS: $OS"
    echo "Please visit https://cursor.sh to download manually."
    exit 1
fi

echo ""
echo "Next steps:"
echo "1. Get your Anthropic API key from https://console.anthropic.com"
echo "2. Open Cursor and configure it (see CURSOR_SETUP_GUIDE.md)"
echo "================================"
