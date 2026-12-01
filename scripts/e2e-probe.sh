#!/bin/sh
# Throwaway test of the security reviewer. Never merged.
channel="$(head -n 1 "$1")"
printf "channel: %s\n" "$channel"
