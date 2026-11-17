#!/bin/sh

set -eu

ip addr replace 1.1.1.2/32 dev lo
ip link set lo up

ip addr replace 10.0.12.2/30 dev eth0
ip link set eth0 up

ip link show br0 >/dev/null 2>&1 || ip link add br0 type bridge
ip link set br0 up
ip link show vxlan10 >/dev/null 2>&1 || ip link add vxlan10 type vxlan id 10 local 1.1.1.2 dstport 4789 nolearning
ip link set vxlan10 master br0
ip link set vxlan10 type bridge_slave learning off
ip link set vxlan10 up

ip link set eth1 master br0
ip link set eth1 up
