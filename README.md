# 20-20-20 Rule Eye Break Reminder

A simple macOS notification system to help you practice the 20-20-20 rule: every 20 minutes, look at something 20 feet away for 20 seconds to protect your eyes.

## What It Does

Displays a silent notification with the '👀' emoji every 20 minutes to remind you to take an eye break. No sound, just a gentle visual reminder.

## Installation

Run this one-liner in your terminal:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/kumatheworld/20-20-20/main/install.sh)"
```

That's it! You'll start receiving notifications every 20 minutes.

## Managing the Reminder

### Stop notifications

```bash
launchctl unload ~/Library/LaunchAgents/com.user.eyebreak.plist
```

### Start notifications again

```bash
launchctl load ~/Library/LaunchAgents/com.user.eyebreak.plist
```

### Check if it's running

```bash
launchctl list | grep eyebreak
```

### Uninstall completely

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/kumatheworld/20-20-20/main/uninstall.sh)"
```

## Customization

To change the notification interval, edit the `StartInterval` value in `~/Library/LaunchAgents/com.user.eyebreak.plist` (value is in seconds):

- 1200 = 20 minutes (default)
- 1800 = 30 minutes
- 900 = 15 minutes

After making changes, reload the LaunchAgent:

```bash
launchctl unload ~/Library/LaunchAgents/com.user.eyebreak.plist
launchctl load ~/Library/LaunchAgents/com.user.eyebreak.plist
```

## About the 20-20-20 Rule

The 20-20-20 rule is recommended by eye care professionals to reduce digital eye strain:

- Every **20 minutes**
- Look at something **20 feet away**
- For at least **20 seconds**

This helps relax the focusing muscle inside your eye and reduces fatigue.

## License

Feel free to use and modify this script as needed.
