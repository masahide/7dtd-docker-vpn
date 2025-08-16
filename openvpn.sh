#!/bin/bash

mkdir -p /dev/net 
mknod /dev/net/tun c 10 200

/usr/sbin/openvpn --config /openvpn/client.ovpn --script-security 2 --up /etc/openvpn/update-resolv-conf.sh --down /etc/openvpn/update-resolv-conf.sh --down-pre --daemon

exec /home/sdtdserver/user.sh
