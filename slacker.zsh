#!/usr/bin/env zsh

# enable extended features
setopt extended_glob

# terminal window dimensions
get_dimensions() {
    LINES=$(tput lines)
    COLUMNS=$(tput cols)
}

# clear screen & hide cursor
init_screen() {
    printf '\033[?1049h'
    printf '\033[?25l'
    printf '\033[2J'
}

# restore terminal
cleanup() {
    printf '\033[?25h'
    printf '\033[?1049l'
}

trap cleanup EXIT INT TERM

get_dimensions
init_screen

# temporary test render
printf '\033[1;1H'
printf '\033[1;33m slacker-tui \033[0m'

printf '\033[2;1H'
printf 'Terminal dimensions: %s x %s' "$COLUMNS" "$LINES"

read -k 1 -s key

