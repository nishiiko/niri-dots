#!/usr/bin/env bash

lockdir=$HOME/.vpnScript
vpn_ip=""
state=$(ivpn status | grep "^VPN" )
state="${state#*: }"
sleep 0.2s

until [ ! -e $lockdir ]; do
	state=$(ivpn status | grep "^VPN" )
	state="${state#*: }"
done

if [ "$state" = "DISCONNECTED" ]; then
	echo '{"text":"VPN Disconnected","class":"disconnected","percentage":0}'
	exit
fi
state=$(ivpn status | grep '^VPN' )
state="${state#*: }"

# until [ ! -z "$vpn_ip" ]; do
# 	vpn_ip=$(curl -s4 --json "" ip.wtf | jq -r '"\(.ip) \(.location.country)"')
# done

until [ "$state" == "CONNECTED" ]; do
	state=$(ivpn status | grep '^VPN' )
	state="${state#*: }"
done

vpn_ip="VPN Connected"

jq -c -n --arg ip "$vpn_ip" '{"text":$ip,"class":"connected","percentage":100}'
