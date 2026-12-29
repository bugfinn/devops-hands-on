# 06 - Subnetting and CIDR

## What is subnetting?

Subnetting is the process of dividing a larger network into smaller logical networks called subnets.

Benefits:

- Better network organization
- Traffic isolation
- Security control
- Efficient IP address allocation

## CIDR

CIDR stands for Classless Inter-Domain Routing.

Example:

```text
192.168.1.0/24
```

- Network address: 192.168.1.0
- Network prefix: /24
- Network bits: 24
- Host bits: 8

An IPv4 address contains 32 bits.

## IP address calculation

Formula:

```text
Total IP addresses = 2^(32 - CIDR)
```

| CIDR | Total IP addresses |
|---|---:|
| /16 | 65,536 |
| /20 | 4,096 |
| /24 | 256 |
| /25 | 128 |
| /26 | 64 |
| /27 | 32 |
| /28 | 16 |
| /32 | 1 |

A larger CIDR prefix represents a smaller network.

## Special CIDR ranges

```text
0.0.0.0/0       All IPv4 addresses
192.168.1.10/32 One specific IPv4 address
```

## Network and broadcast addresses

Example:

```text
Network:        192.168.1.0/24
Network address: 192.168.1.0
First host:      192.168.1.1
Last host:       192.168.1.254
Broadcast:       192.168.1.255
```

A conventional /24 IPv4 LAN normally has 254 usable host addresses.

## AWS VPC subnetting

Example architecture:

```text
VPC:            10.0.0.0/16
Public subnet:  10.0.1.0/24
Private subnet: 10.0.2.0/24
```

Public and private subnet behavior is determined by associated route tables, not CIDR ranges or subnet names.

### AWS reserved IP addresses

AWS reserves five IPv4 addresses per subnet.

Example:

```text
Subnet:       10.0.1.0/24
Total IPs:    256
Reserved IPs: 5
Available IPs: 251
```

## Practical commands

### Check interface IP and CIDR

```bash
ip -br addr
```

Displays network interfaces, IP addresses and CIDR prefixes.

### Check connected network routes

```bash
ip route
```

Displays the kernel routing table and connected network prefixes.

### Calculate total IP addresses

```bash
python3 -c "import ipaddress; n=ipaddress.ip_network('192.168.1.0/24'); print(n.num_addresses)"
```

Expected output:

```text
256
```

### Check subnet membership

```bash
python3 -c "import ipaddress; print(ipaddress.ip_address('10.0.1.50') in ipaddress.ip_network('10.0.1.0/24'))"
```

Expected output:

```text
True
```

This checks whether a specific IP address belongs to the given subnet.

## Key takeaways

- Subnetting divides a network into smaller networks.
- CIDR defines the network prefix length.
- IPv4 contains 32 bits.
- A larger CIDR prefix means fewer IP addresses.
- /32 represents one IPv4 address.
- /0 matches all IPv4 addresses.
- AWS reserves five IPv4 addresses per subnet.
