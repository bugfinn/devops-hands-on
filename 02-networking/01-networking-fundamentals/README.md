# Networking Fundamentals

## 1. What is Networking?

Computer networking is the connection of two or more devices so they can communicate and exchange data.

Examples:

- Home Wi-Fi network
- Office network
- University network
- Internet

The internet is a global network of interconnected networks.

## 2. IP Address

An IP address identifies a network interface so devices can communicate and data can be routed to the correct destination.

Two main IP versions:

| Version | Example | Size |
|---|---|---|
| IPv4 | `192.168.1.10` | 32 bits |
| IPv6 | `2001:db8::1` | 128 bits |

IPv4 addresses are commonly written as four decimal numbers separated by dots.

## 3. MAC Address

A MAC address is a link-layer identifier associated with a network interface.

Example:

```text
00:1A:2B:3C:4D:5E
```

IP addresses are used for network addressing and routing, while MAC addresses are used for communication over local network links.

A computer can have multiple network interfaces, each with its own MAC address.

## 4. Network Packets

Data is divided into smaller units for transmission across networks.

A simplified communication process:

1. An application creates data.
2. Networking protocols prepare the data.
3. Data travels through a network interface.
4. Routers forward traffic towards its destination.
5. The destination receives and processes the data.
6. A response may travel back.

Packets contain addressing and other protocol information required for communication.

## 5. Switch vs Router

| Switch | Router |
|---|---|
| Connects devices within a local network | Connects different networks |
| Forwards Ethernet frames | Forwards IP packets |
| Uses MAC addresses for forwarding | Uses routing information and destination IPs |

A default gateway is commonly the router that forwards traffic outside the local network.

## 6. Private IP vs Public IP

### Private IPv4 addresses

Private address ranges:

| Range | CIDR |
|---|---|
| `10.0.0.0` – `10.255.255.255` | `10.0.0.0/8` |
| `172.16.0.0` – `172.31.255.255` | `172.16.0.0/12` |
| `192.168.0.0` – `192.168.255.255` | `192.168.0.0/16` |

Private IP addresses are used inside private networks and are not directly routed across the public internet.

### Public IP addresses

Public IP addresses are globally routable addresses used for communication across the internet.

### NAT

Network Address Translation (NAT) translates network addresses between networks.

A home router commonly allows multiple devices with private IP addresses to share its public IPv4 address for internet access.

## 7. LAN and WAN

| LAN | WAN |
|---|---|
| Local Area Network | Wide Area Network |
| Covers a limited geographical area | Covers a larger geographical area |
| Home, office, computer lab | Connects networks across cities or countries |

The internet is a global system of interconnected networks.

## 8. Linux Networking Commands

### Display network interfaces and addresses

```bash
ip addr
```

Displays network interfaces, IPv4 addresses and IPv6 addresses.

### Display link-layer information

```bash
ip link
```

Displays network interface information, including MAC addresses and interface state.

### Display routing table

```bash
ip route
```

Displays routes used by Linux to determine where network traffic should go.

### Test local networking

```bash
ping 127.0.0.1
```

Tests communication with the local loopback interface.

### Test connectivity to an IP

```bash
ping -c 4 1.1.1.1
```

Sends four ICMP Echo Requests to the specified IP address.

### Test domain connectivity

```bash
ping -c 4 google.com
```

Uses domain-name resolution before attempting the ICMP connectivity test.

Note: Ping failures do not always indicate that a destination is unavailable. ICMP traffic may be blocked.

## 9. Important Networking Terms

| Term | Meaning |
|---|---|
| IP address | Network-layer address |
| MAC address | Link-layer interface identifier |
| Packet | Network-layer data unit |
| Switch | Connects devices within a LAN |
| Router | Forwards traffic between networks |
| Gateway | Next-hop device used to reach another network |
| LAN | Local Area Network |
| WAN | Wide Area Network |
| NAT | Network Address Translation |
| Loopback | Local communication with the same machine |

## 10. DevOps and Cloud Relevance

Networking fundamentals are important for:

- AWS VPC networking
- EC2 connectivity
- Public and private subnets
- Load balancers
- Security groups
- Docker networking
- Server communication
- Network troubleshooting

## 11. Practical Commands Executed

```bash
ip addr
ip link
ip route
ping -c 4 1.1.1.1
ping -c 4 google.com
```

## Key Takeaways

- IP addresses provide network addressing.
- MAC addresses identify network interfaces at the link layer.
- Switches connect devices within local networks.
- Routers forward traffic between networks.
- Private and public IP addresses serve different purposes.
- NAT allows private network devices to communicate through a public-facing address.
- `ip addr`, `ip link` and `ip route` inspect Linux networking.
- `ping` tests ICMP connectivity, not every aspect of network availability.
