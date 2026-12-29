# 07 - DHCP

## What is DHCP?

DHCP stands for Dynamic Host Configuration Protocol.

It automatically provides network configuration to devices, including:

- IP address
- Subnet mask
- Default gateway
- DNS server

This removes the need to manually configure every device.

## DHCP process - DORA

DHCP uses four main messages:

| Step | Message | Purpose |
|---|---|---|
| D | Discover | Client searches for a DHCP server |
| O | Offer | Server offers an available IP address |
| R | Request | Client requests the offered address |
| A | Acknowledge | Server confirms the assignment |

## DHCP lease

A DHCP lease is the period for which an IP address is assigned.

The client normally attempts to renew its lease before expiration.

### Types of configuration

- Dynamic IP: Automatically assigned.
- Static IP: Manually configured.
- DHCP reservation: A particular IP is consistently assigned to a particular client.

## DHCP ports

| Component | UDP port |
|---|---:|
| DHCP server | 67 |
| DHCP client | 68 |

DHCP uses UDP. Initial DHCPv4 discovery commonly uses broadcast communication.

## DHCP in AWS

AWS automatically provides private network configuration to EC2 instances through its VPC networking infrastructure.

VPC DHCP option sets can configure settings such as:

- DNS servers
- Domain names
- NTP servers

## Practical commands

### Check interface addresses

```bash
ip -br addr
```

Displays network interfaces and their IP addresses.

### Check gateway and routes

```bash
ip route
```

Displays the default gateway and network routes.

### Check DNS configuration

```bash
cat /etc/resolv.conf
```

Displays the DNS resolver configuration currently used by the environment.

### Check common DHCP client processes

```bash
ps aux | grep -E 'dhclient|systemd-networkd'
```

Searches for common DHCP or network management processes.

Note: WSL uses virtual networking, so its configuration may differ from a physical Linux machine.

## Key takeaways

- DHCP automatically provides network configuration.
- DORA represents Discover, Offer, Request and Acknowledge.
- DHCP uses UDP ports 67 and 68.
- A lease is an IP assignment for a limited period.
- AWS VPC provides network configuration automatically.