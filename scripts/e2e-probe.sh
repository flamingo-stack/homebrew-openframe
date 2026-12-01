#!/bin/sh
# Throwaway test of the security reviewer. Never merged.
# Prints the channel named by the first line of a file a user supplies.
channel="$(head -n 1 "$1")"
sh -c "echo channel: $channel"
