#!/bin/bash
set -e

cat > /etc/frr/daemons <<'EOF'
zebra=yes
bgpd=yes
ospfd=yes
vtysh_enable=yes
zebra_options=" -A 127.0.0.1 -s 90000000"
bgpd_options=" -A 127.0.0.1"
ospfd_options=" -A 127.0.0.1"
EOF

cat > /etc/frr/frr.conf <<'EOF'
frr defaults traditional
hostname router
log stdout informational
service integrated-vtysh-config
!
EOF

chown frr:frr /etc/frr/daemons /etc/frr/frr.conf
chmod 640 /etc/frr/daemons /etc/frr/frr.conf

if [ "$(cat /proc/sys/net/ipv4/ip_forward)" != 1 ]; then
    sysctl -w net.ipv4.ip_forward=1
fi

mkdir -p /run/frr
chown frr:frr /run/frr

source /usr/lib/frr/frrcommon.sh
exec /usr/lib/frr/watchfrr $(daemon_list)
