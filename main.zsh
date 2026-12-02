#!/usr/bin/env zsh
#
# configuration
setopt extended_glob

# temporary hardcoded article data
articles=(
	"Not All Hours Can Be Trusted Equally"
	"Journals Aren't Timesheets"
	"How to get Prometheus Powers"
)

selected=1

# terminal management

get_dimensions(){
	LINES=$(tput lines)
	COLUMNS=$(tput cols)
}

# \033 = ANSI esc. char(27)
# ?1049h = enables alternate screen buffer
# ?25 = controls cursor visibility. 
#	l = disable cursor
#	h = enable cursor
# 2J = clears visible terminal screen
# 	doesn't move cursor to beginning. that's why it's often combined with '\033[H'
init_screen(){
	printf '\033[?1049h'
	printf '\033[?25l'
	printf '\033[2J'
	printf '\033[H'
}

# reverses what init_screen does
# ?25h = enable cursor
# ?1049l = disables alternate screen buffer
cleanup(){
	printf '\033[?25h'
	printf '\033[?1049l'
}

trap cleanup EXIT
trap 'exit 130' INT TERM

############################################################
# render

draw_header(){
	printf '\03[1;33mslacker\033[0m'
	printf '                                                  '
	printf '\033[90mv0.0.1\033[0m'

	printf '\033[3;1H'
	printf '\033[1mLatest articles\033
