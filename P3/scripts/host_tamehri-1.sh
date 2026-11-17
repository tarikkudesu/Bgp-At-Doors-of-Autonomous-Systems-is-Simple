#!/bin/sh

set -eu

ip addr replace 20.1.1.1/24 dev eth1
ip link set eth1 up
