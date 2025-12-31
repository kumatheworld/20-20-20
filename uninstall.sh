#!/bin/bash

set -e

INSTALL_DIR="$HOME/Library/Application Support/20-20-20"
PLIST_FILE="$HOME/Library/LaunchAgents/com.user.eyebreak.plist"

echo "Uninstalling 20-20-20 Eye Break Reminder..."
echo ""

# Unload the LaunchAgent
if [ -f "$PLIST_FILE" ]; then
    launchctl unload "$PLIST_FILE" 2>/dev/null || true
    echo "✓ Unloaded LaunchAgent"

    # Remove the plist file
    rm "$PLIST_FILE"
    echo "✓ Removed LaunchAgent plist"
else
    echo "LaunchAgent not found"
fi

# Remove the installation directory
if [ -d "$INSTALL_DIR" ]; then
    rm -rf "$INSTALL_DIR"
    echo "✓ Removed installation directory"
else
    echo "Installation directory not found"
fi

echo ""
echo "Uninstallation complete!"
echo "The eye break reminder has been removed."
