start_spinner() {
	# No client of our own to spin on (see switch_client in helpers.sh).
	[ -n "$RESURRECT_NO_CLIENT" ] && return 0
	$CURRENT_DIR/tmux_spinner.sh "$1" "$2" &
	export SPINNER_PID=$!
}

stop_spinner() {
	[ -n "$SPINNER_PID" ] && kill $SPINNER_PID
}
