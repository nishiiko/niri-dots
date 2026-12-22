#!/usr/bin/env bash

lastline=

while read -r line; do
	if echo $line | grep "wgivpn.*UP" || echo $line | grep "Deleted"; then
		sleep 0.2s
		pkill -RTMIN+8 waybar
	fi
done < <(ip monitor link)
