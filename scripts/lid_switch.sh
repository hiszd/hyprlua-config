#!/bin/bash

# Path to the lid state file
LID_FILE="/proc/acpi/button/lid/LID0/state"

# Check if the file actually exists before reading it
if [ ! -f "$LID_FILE" ]; then
    echo "Error: $LID_FILE does not exist. Check your system path."
    exit 1
fi

# Determine the state and execute commands
if grep -q "closed" "$LID_FILE"; then
    echo "Lid is CLOSED."
    hyprctl eval 'hl.monitor({ output = "eDP-1", disabled = true })'
    
    # === INSERT YOUR COMMANDS FOR CLOSED LID HERE ===
    # Example: systemctl suspend
    
elif grep -q "open" "$LID_FILE"; then
    echo "Lid is OPEN."
    hyprctl eval 'hl.monitor({ output = "eDP-1", disabled = false })'
    
    # === INSERT YOUR COMMANDS FOR OPEN LID HERE ===
    # Example: echo "Welcome back!"
    
else
    echo "Error: Could not determine lid state."
    exit 1
fi
