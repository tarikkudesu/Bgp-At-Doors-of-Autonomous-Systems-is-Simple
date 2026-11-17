#!/bin/sh

set -eu

ip addr replace 20.1.1.2/24 dev eth0
ip link set eth0 up
