#!/bin/bash

# Script to thaw Deep Freeze on Mac
# Make sure to run this script with sudo privileges

# Check if running with sudo
if [ "$EUID" -ne 0 ]; then 
    echo "Please run as root (use sudo)"
    exit 1
fi

# Path to Deep Freeze CLI tool
DF_CLI="/Library/Application Support/Faronics/Deep Freeze/CLI/deepfreeze"

# Check if Deep Freeze is installed
if [ ! -f "$DF_CLI" ]; then
    echo "Deep Freeze CLI tool not found at: $DF_CLI"
    exit 1
fi

# Attempt to thaw Deep Freeze
echo "Attempting to thaw Deep Freeze..."
"$DF_CLI" --thaw

# Check the exit status
if [ $? -eq 0 ]; then
    echo "Deep Freeze has been thawed successfully"
    echo "System will need to restart to complete the process"
    echo "Would you like to restart now? (y/n)"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        shutdown -r now
    else
        echo "Please restart your computer manually to complete the thaw process"
    fi
else
    echo "Failed to thaw Deep Freeze. Please check your permissions and try again"
    exit 1
fi
