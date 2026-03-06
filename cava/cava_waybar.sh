#!/bin/bash
# Cava output for Waybar — reads from FIFO and formats as bar characters

FIFO="/tmp/cava.fifo"
BAR_CHARS=("▁" "▂" "▃" "▄" "▅" "▆" "▇" "█")

# Create FIFO if it doesn't exist
[[ -p "$FIFO" ]] || mkfifo "$FIFO"

# Start cava in the background if not running
if ! pgrep -x cava > /dev/null; then
    cava -p ~/.config/cava/config &
    disown
    sleep 0.5
fi

# Read from FIFO and format
while read -r line < "$FIFO"; do
    output=""
    IFS=';' read -ra values <<< "$line"
    for val in "${values[@]}"; do
        idx=$val
        if (( idx >= ${#BAR_CHARS[@]} )); then
            idx=$(( ${#BAR_CHARS[@]} - 1 ))
        fi
        if (( idx < 0 )); then
            idx=0
        fi
        output+="${BAR_CHARS[$idx]}"
    done
    echo "$output"
done
