#!/usr/bin/env bash
# macOS system preferences via defaults commands
# These take effect on next login or after `killall SystemUIServer`

# Finder: show hidden files
defaults write com.apple.finder AppleShowAllFiles -bool true

# Finder: show file extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Finder: show path bar
defaults write com.apple.finder ShowPathbar -bool true

# Finder: show status bar
defaults write com.apple.finder ShowStatusBar -bool true

# Finder: default to list view
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# Finder: disable warning when changing file extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# Dock: auto-hide
defaults write com.apple.dock autohide -bool true

# Dock: remove auto-hide delay
defaults write com.apple.dock autohide-delay -float 0

# Dock: minimize windows into their application icon
defaults write com.apple.dock minimize-to-application -bool true

# Keyboard: fast key repeat
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# Trackpad: tap to click
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true

# Screenshots: save to ~/Screenshots instead of Desktop
mkdir -p "$HOME/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Screenshots"

# Disable "Are you sure you want to open this application?" dialog
defaults write com.apple.LaunchServices LSQuarantine -bool false

killall Finder 2>/dev/null || true
killall Dock 2>/dev/null || true
