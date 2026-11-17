#!/bin/sh

set -eu

ip addr replace 1.1.1.1/32 dev lo
ip link set lo up

ip addr replace 10.0.12.1/30 dev eth0
ip link set eth0 up

ip addr replace 10.0.13.1/30 dev eth1
ip link set eth1 up

ip addr replace 10.0.14.1/30 dev eth2
ip link set eth2 up
