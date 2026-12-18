#!/usr/bin/env bash

lockdir=$HOME/.vpnScript
lastline=

while read -r line; do
	if echo $line | grep "wgivpn.*UP" || \
	echo $line | grep "Deleted"; then
		if [ ! -e $lockdir ]; then
			pkill -RTMIN+8 waybar
		fi
	fi
done < <(ip monitor link)
