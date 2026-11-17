# BGP EVPN - P3

## Addressing plan

### Router underlay and loopbacks

| Device | Underlay | Host-facing port | Loopback |
|---|---|---|---|
| `router_tamehri-1` | `eth0: 10.0.12.1/30`, `eth1: 10.0.13.1/30`, `eth2: 10.0.14.1/30` | - | `1.1.1.1/32` |
| `router_tamehri-2` | `eth0: 10.0.12.2/30` | `eth1` | `1.1.1.2/32` |
| `router_tamehri-3` | `eth1: 10.0.13.2/30` | `eth0` | `1.1.1.3/32` |
| `router_tamehri-4` | `eth2: 10.0.14.2/30` | `eth0` | `1.1.1.4/32` |

### Host addresses

| Device | Interface | Final IP |
|---|---|---|
| `host_tamehri-1` | `eth1` | `20.1.1.1/24` |
| `host_tamehri-2` | `eth0` | `20.1.1.2/24` |
| `host_tamehri-3` | `eth0` | `20.1.1.3/24` |

---

# Stage 1: Configure the routers

Start the four routers in GNS3 and apply the following configurations.

## Router 1: Route Reflector

### Linux configuration

```sh
ip addr replace 1.1.1.1/32 dev lo
ip link set lo up

ip addr replace 10.0.12.1/30 dev eth0
ip addr replace 10.0.13.1/30 dev eth1
ip addr replace 10.0.14.1/30 dev eth2

ip link set eth0 up
ip link set eth1 up
ip link set eth2 up
```

### FRRouting configuration

```text
configure terminal
hostname router_tamehri-1

router ospf
 ospf router-id 1.1.1.1
 network 1.1.1.1/32 area 0
 network 10.0.12.0/30 area 0
 network 10.0.13.0/30 area 0
 network 10.0.14.0/30 area 0
exit

router bgp 65000
 bgp router-id 1.1.1.1
 no bgp default ipv4-unicast
 neighbor 1.1.1.2 remote-as 65000
 neighbor 1.1.1.2 update-source lo
 neighbor 1.1.1.3 remote-as 65000
 neighbor 1.1.1.3 update-source lo
 neighbor 1.1.1.4 remote-as 65000
 neighbor 1.1.1.4 update-source lo
 address-family l2vpn evpn
  neighbor 1.1.1.2 activate
  neighbor 1.1.1.2 route-reflector-client
  neighbor 1.1.1.3 activate
  neighbor 1.1.1.3 route-reflector-client
  neighbor 1.1.1.4 activate
  neighbor 1.1.1.4 route-reflector-client
 exit-address-family
exit

end
write memory
```

## Router 2: VTEP

### Linux configuration

```sh
ip addr replace 1.1.1.2/32 dev lo
ip link set lo up

ip addr replace 10.0.12.2/30 dev eth0
ip link set eth0 up

ip link show br0 >/dev/null 2>&1 || ip link add br0 type bridge
ip link set br0 up

ip link show vxlan10 >/dev/null 2>&1 || \
  ip link add vxlan10 type vxlan id 10 local 1.1.1.2 dstport 4789 nolearning

ip link set vxlan10 master br0
ip link set vxlan10 type bridge_slave learning off
ip link set vxlan10 up

ip link set eth1 master br0
ip link set eth1 up
```

### FRRouting configuration

```text
configure terminal
hostname router_tamehri-2

router ospf
 ospf router-id 1.1.1.2
 network 1.1.1.2/32 area 0
 network 10.0.12.0/30 area 0
exit

router bgp 65000
 bgp router-id 1.1.1.2
 no bgp default ipv4-unicast
 neighbor 1.1.1.1 remote-as 65000
 neighbor 1.1.1.1 update-source lo
 address-family l2vpn evpn
  neighbor 1.1.1.1 activate
  advertise-all-vni
 exit-address-family
exit

end
write memory
```

## Router 3: VTEP

### Linux configuration

```sh
ip addr replace 1.1.1.3/32 dev lo
ip link set lo up

ip addr replace 10.0.13.2/30 dev eth1
ip link set eth1 up

ip link show br0 >/dev/null 2>&1 || ip link add br0 type bridge
ip link set br0 up

ip link show vxlan10 >/dev/null 2>&1 || \
  ip link add vxlan10 type vxlan id 10 local 1.1.1.3 dstport 4789 nolearning

ip link set vxlan10 master br0
ip link set vxlan10 type bridge_slave learning off
ip link set vxlan10 up

ip link set eth0 master br0
ip link set eth0 up
```

### FRRouting configuration

```text
configure terminal
hostname router_tamehri-3

router ospf
 ospf router-id 1.1.1.3
 network 1.1.1.3/32 area 0
 network 10.0.13.0/30 area 0
exit

router bgp 65000
 bgp router-id 1.1.1.3
 no bgp default ipv4-unicast
 neighbor 1.1.1.1 remote-as 65000
 neighbor 1.1.1.1 update-source lo
 address-family l2vpn evpn
  neighbor 1.1.1.1 activate
  advertise-all-vni
 exit-address-family
exit

end
write memory
```

## Router 4: VTEP

### Linux configuration

```sh
ip addr replace 1.1.1.4/32 dev lo
ip link set lo up

ip addr replace 10.0.14.2/30 dev eth2
ip link set eth2 up

ip link show br0 >/dev/null 2>&1 || ip link add br0 type bridge
ip link set br0 up

ip link show vxlan10 >/dev/null 2>&1 || \
  ip link add vxlan10 type vxlan id 10 local 1.1.1.4 dstport 4789 nolearning

ip link set vxlan10 master br0
ip link set vxlan10 type bridge_slave learning off
ip link set vxlan10 up

ip link set eth0 master br0
ip link set eth0 up
```

### FRRouting configuration

```text
configure terminal
hostname router_tamehri-4

router ospf
 ospf router-id 1.1.1.4
 network 1.1.1.4/32 area 0
 network 10.0.14.0/30 area 0
exit

router bgp 65000
 bgp router-id 1.1.1.4
 no bgp default ipv4-unicast
 neighbor 1.1.1.1 remote-as 65000
 neighbor 1.1.1.1 update-source lo
 address-family l2vpn evpn
  neighbor 1.1.1.1 activate
  advertise-all-vni
 exit-address-family
exit

end
write memory
```

---

# Stage 2: Verify the underlay and BGP sessions

Keep all hosts stopped.

## Verify OSPF

On `router_tamehri-1`:

```sh
vtysh -c 'show ip ospf neighbor'
```

## Verify BGP EVPN sessions

On `router_tamehri-1`:

```sh
vtysh -c 'show bgp l2vpn evpn summary'
```

---

# Stage 3: All hosts disabled - Type 3 routes only

All three hosts must remain stopped in GNS3.

On each VTEP:

```sh
vtysh -c 'show evpn vni'
```

Expected result:

```text
VNI 10 is present.
```

On the Route Reflector:

```sh
vtysh -c 'show bgp l2vpn evpn'
```

Expected result:

- One EVPN Type 3 route from each VTEP.
- No EVPN Type 2 host MAC routes.
- Route target associated with VNI 10.

Do not continue if Type 2 routes already exist. Confirm that all hosts are stopped and clear any stale dynamic MAC entries or restart the VTEPs if necessary.

---

# Stage 4: Start one host without an IP address

```sh
ip link set eth1 up
```

On `router_tamehri-2`:

```sh
bridge fdb show
vtysh -c 'show bgp l2vpn evpn'
```

On the Route Reflector:

```sh
vtysh -c 'show bgp l2vpn evpn'
```

Expected result:

- The host MAC is learned locally on `router_tamehri-2`.
- One EVPN Type 2 route appears for the activated host MAC.
- The host still has no IPv4 address.

---

# Stage 5: Start all hosts and assign test IP addresses

Start the other two hosts in GNS3.

## Host 1

```sh
ip addr replace 20.1.1.1/24 dev eth1
ip link set eth1 up
```

## Host 2

```sh
ip addr replace 20.1.1.2/24 dev eth0
ip link set eth0 up
```

## Host 3

```sh
ip addr replace 20.1.1.3/24 dev eth0
ip link set eth0 up
```

On the Route Reflector, confirm that Type 2 routes now exist for the active host MAC addresses:

```sh
vtysh -c 'show bgp l2vpn evpn'
```

---

# Stage 6: End-to-end connectivity test

From `host_tamehri-1`:

```sh
ping 20.1.1.2
ping 20.1.1.3
```

From `host_tamehri-2`:

```sh
ping 20.1.1.1
ping 20.1.1.3
```
