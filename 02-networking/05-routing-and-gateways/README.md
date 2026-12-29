# Routing and Gateways

## 1. Routing

Routing is the process of selecting a network path to deliver packets toward a destination.

A device uses its routing table to determine where a packet should be sent.

Examples:

- Local network traffic can use a directly connected route.
- Remote network traffic can use a gateway.

---

## 2. Default Gateway

A default gateway is the next-hop router used when no more specific route matches a destination.

Example:

```text
PC IP:           192.168.1.5
Local network:   192.168.1.0/24
Default gateway: 192.168.1.1
```

Traffic examples:

```text
192.168.1.10 → Direct local route
8.8.8.8      → Default gateway
```

A gateway can provide access to the internet or other private networks.

---

## 3. Routing Table

A routing table contains rules that help the operating system select a path for outgoing packets.

Example:

```text
default via 172.25.64.1 dev eth0
172.25.64.0/20 dev eth0 src 172.25.70.5
```

| Part | Meaning |
|---|---|
| default | Fallback route |
| via | Next-hop gateway |
| dev | Network interface |
| src | Preferred source IP |
| CIDR | Destination network range |

---

## 4. Longest Prefix Match

When multiple routes match a destination, the most specific matching prefix is generally selected.

Example:

```text
10.0.0.0/8
10.1.0.0/16
10.1.2.0/24
```

For destination `10.1.2.50`, the `/24` route is selected because it is the most specific match.

---

## 5. Practical Commands

### Display Routing Table

```bash
ip route
```

Displays IPv4 routes, interfaces and gateways.

### Check Default Route

```bash
ip route show default
```

Displays the configured default IPv4 route.

### Check Route to a Destination

```bash
ip route get 8.8.8.8
```

Shows the route, next hop, interface and preferred source IP that would be used.

This command does not need to send a packet to the destination.

### Check Loopback Route

```bash
ip route get 127.0.0.1
```

Shows how traffic to the local loopback address is routed.

### Check Network Interfaces

```bash
ip addr
```

Displays local network interfaces and assigned IP addresses.

All these commands are read-only and do not modify routing configuration.

---

## 6. AWS VPC Route Tables

AWS VPC uses route tables to determine where subnet traffic should be directed.

Example public subnet route table:

| Destination | Target |
|---|---|
| 10.0.0.0/16 | local |
| 0.0.0.0/0 | Internet Gateway |

Example private subnet outbound route:

| Destination | Target |
|---|---|
| 10.0.0.0/16 | local |
| 0.0.0.0/0 | NAT Gateway |

Important:

- `local` provides routing within the VPC CIDR.
- `0.0.0.0/0` is the default IPv4 route.
- Internet access also depends on addressing, subnet configuration and security rules.

---

## 7. Routing vs NAT

| Routing | NAT |
|---|---|
| Selects a network path | Translates IP addresses |
| Determines where packets go | Changes address information |
| Uses routing tables | Uses translation mappings |

A router can perform both routing and NAT, but they are separate functions.

---

## 8. Key Takeaways

- Routing selects a path toward a destination.
- A routing table contains destination-based rules.
- A default gateway handles destinations without a more specific route.
- Directly connected networks do not require a gateway.
- Longest prefix match selects the most specific matching route.
- `ip route` displays routing information.
- `ip route get` checks the selected route.
- AWS VPC route tables control subnet traffic paths.
- Routing and NAT are separate concepts.

---

## 9. Real-World Relevance

Routing and gateways are essential for:

- AWS VPC
- Public and private subnets
- Internet Gateways
- NAT Gateways
- Linux networking
- VPN connectivity
- Docker networking
- Network troubleshooting
