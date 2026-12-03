#!/usr/bin/env bash
#
# recommend to run from PC (WSL on Windows for me). 
# 

set -euo pipefail

sync() {
    log "Step 1/2: Deck -> PC (newer files on Deck)"
    # Either set up router to resolve hostname or update with deck's IP address
    rsync -av --progress deck@"$YOUR_IP_ADDRESS":/home/deck/Emulations/saves/dolphin/ /mnt/c/Users/"$YOUR_WINDOWS_USERNAME"/Emulation/saves/dolphin/
    log "Step 2/2: PC -> Deck (newer files on PC)"
    rsync -av --progress /mnt/c/Users/"$YOUR_WINDOWS_USERNAME"/Emulation/saves/dolphin/ deck@"$YOUR_IP_ADDRESS":/home/deck/Emulations/saves/dolphin/
    log "Sync complete. Replaced files (if any) are in .sync-backups/$ts on each side."
}

read -r -p "Steam Deck IP address: " YOUR_IP_ADDRESS
read -r -p "Windows Username: " YOUR_WINDOWS_USERNAME