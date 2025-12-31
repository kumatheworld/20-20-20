#!/bin/bash

set -e

GITHUB_REPO="https://raw.githubusercontent.com/kumatheworld/20-20-20/main"
INSTALL_DIR="$HOME/Library/Application Support/20-20-20"
PLIST_FILE="$HOME/Library/LaunchAgents/com.user.eyebreak.plist"

echo "Installing 20-20-20 Eye Break Reminder..."
echo ""

# Create installation directory
mkdir -p "$INSTALL_DIR"
echo "✓ Created installation directory at $INSTALL_DIR"

# Download the reminder script
echo "Downloading eye-break-reminder.sh..."
curl -fsSL "$GITHUB_REPO/eye-break-reminder.sh" -o "$INSTALL_DIR/eye-break-reminder.sh"
chmod +x "$INSTALL_DIR/eye-break-reminder.sh"
echo "✓ Downloaded and made executable"

# Check if LaunchAgents directory exists
if [ ! -d "$HOME/Library/LaunchAgents" ]; then
    mkdir -p "$HOME/Library/LaunchAgents"
    echo "✓ Created LaunchAgents directory"
fi

# Create the plist with the correct path
cat > "$PLIST_FILE" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.user.eyebreak</string>
    <key>ProgramArguments</key>
    <array>
        <string>$INSTALL_DIR/eye-break-reminder.sh</string>
    </array>
    <key>StartInterval</key>
    <integer>1200</integer>
    <key>RunAtLoad</key>
    <true/>
</dict>
</plist>
EOF

echo "✓ Created LaunchAgent plist"

# Unload existing agent if it's running
launchctl unload "$PLIST_FILE" 2>/dev/null || true

# Load the LaunchAgent
launchctl load "$PLIST_FILE"
echo "✓ Loaded LaunchAgent"

echo ""
echo "Installation complete!"
echo "You will receive a '👀' notification every 20 minutes."
echo ""
echo "To uninstall, run:"
echo "  /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/kumatheworld/20-20-20/main/uninstall.sh)\""
