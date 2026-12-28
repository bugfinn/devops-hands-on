# Ports and Protocols

## 1. What is a Port?

A port is a logical number used by the operating system to identify network communication endpoints.

An IP address identifies the destination machine or network interface, while a port helps deliver traffic to the appropriate service or socket.

Examples:

- SSH: TCP 22
- HTTP: TCP 80
- HTTPS: TCP 443
- Fastify: commonly TCP 3000
- PostgreSQL: TCP 5432
- Redis: TCP 6379

Applications can also use non-standard ports.

---

## 2. Port Number Range

TCP and UDP use 16-bit port numbers.

```text
2^16 = 65536 possible values
```

Port number range:

```text
0–65535
```

Port 0 is reserved and is not normally used as a regular communication endpoint.

### Port Categories

| Category | Range |
|---|---|
| Well-known | 0–1023 |
| Registered | 1024–49151 |
| Dynamic / Ephemeral | 49152–65535 |

Linux systems can use a different configured ephemeral port range.

---

## 3. Source and Destination Ports

Network communication uses both source and destination ports.

Example:

```text
Source:      192.168.1.5:52000
Destination: 10.0.1.10:3000
Protocol:    TCP
```

The destination port identifies the receiving service.

The source port helps identify the client communication endpoint so that responses can be delivered to the correct connection.

Example:

```bash
curl http://10.0.1.10:3000
```

Here:

- `10.0.1.10` is the destination IP.
- `3000` is the destination port.
- The operating system normally selects the source port automatically.

---

## 4. Common Ports and Protocols

| Service / Protocol | Port | Transport |
|---|---:|---|
| SSH | 22 | TCP |
| DNS | 53 | UDP/TCP |
| DHCP (IPv4) | 67/68 | UDP |
| HTTP | 80 | TCP |
| HTTPS | 443 | TCP |
| SMTP | 25 | TCP |
| NTP | 123 | UDP |
| MySQL | 3306 | TCP |
| PostgreSQL | 5432 | TCP |
| Redis | 6379 | TCP |

Port numbers are conventions or assignments. Using a specific port does not automatically make traffic follow a particular application protocol.

For example, HTTP can run on port 3000 or 8080.

---

## 5. TCP vs UDP Ports

TCP and UDP maintain separate port spaces.

```text
TCP 53 is different from UDP 53
```

### TCP

- Connection-oriented
- Reliable delivery
- Ordered data
- Retransmission
- Connection handshake

Examples:

- SSH
- HTTP over TCP
- PostgreSQL

### UDP

- Connectionless
- No guaranteed delivery
- No guaranteed ordering
- No transport-level handshake

Examples:

- DNS common queries
- DHCP
- NTP

---

## 6. Listening Ports

A listening TCP socket waits for incoming connections.

Example:

```text
127.0.0.1:3000
```

This means the application is listening on port 3000 on the loopback interface.

### Bind Addresses

| Address | Meaning |
|---|---|
| 127.0.0.1 | Loopback interface only |
| 0.0.0.0 | All available IPv4 interfaces when binding |
| Specific IP | Selected local interface/address |

Binding to `0.0.0.0` does not automatically make an application publicly accessible.

External access also depends on:

- Network routing
- Firewall rules
- AWS Security Groups
- Docker port publishing
- Correct destination IP

---

## 7. Practical Commands

### Check Listening TCP Ports

```bash
ss -tln
```

| Option | Meaning |
|---|---|
| `-t` | TCP |
| `-l` | Listening |
| `-n` | Numeric addresses and ports |

### Check Associated Processes

```bash
ss -tlnp
```

`-p` displays associated process information when permissions allow.

### Check UDP Sockets

```bash
ss -uln
```

`-u` filters UDP sockets.

### Check Configured Ephemeral Port Range

```bash
cat /proc/sys/net/ipv4/ip_local_port_range
```

Example output:

```text
32768 60999
```

### Check a Specific Listening Port

```bash
ss -tln 'sport = :3000'
```

This checks whether a local TCP socket is listening on port 3000.

---

## 8. Hands-on: Create a Listening Port

Start a temporary HTTP server from a non-sensitive practice directory:

```bash
python3 -m http.server 8000 --bind 127.0.0.1
```

Open another terminal and verify the listening socket:

```bash
ss -tln 'sport = :8000'
```

Check the associated process:

```bash
ss -tlnp 'sport = :8000'
```

Send an HTTP request:

```bash
curl -I http://127.0.0.1:8000
```

Expected result: HTTP response headers.

Stop the server in the original terminal:

```text
Ctrl + C
```

Verify again:

```bash
ss -tln 'sport = :8000'
```

The listening socket should no longer exist.

---

## 9. Docker Port Mapping

Example:

```bash
docker run -p 8080:3000 my-app
```

Reference only: `my-app` is a placeholder image.

```text
Host port:      8080
Container port: 3000
```

Traffic flow:

```text
localhost:8080 → Container:3000 → Application
```

The application must bind to an appropriate container interface to receive externally published traffic.

---

## 10. AWS Security Groups

Example inbound rules:

| Service | Protocol | Port | Source |
|---|---|---:|---|
| SSH | TCP | 22 | Trusted IP |
| HTTP | TCP | 80 | 0.0.0.0/0 |
| HTTPS | TCP | 443 | 0.0.0.0/0 |
| Custom TCP | TCP | 3000 | ALB Security Group |

A listening application is not necessarily reachable from external clients.

For example, a Fastify application behind an Application Load Balancer can allow port 3000 only from the ALB security group.

---

## 11. Troubleshooting

If an application is not reachable, check:

1. Is the application running?
2. Is it listening on the expected port?
3. Is it bound to localhost or all interfaces?
4. Is the destination IP correct?
5. Is network routing available?
6. Is the OS firewall blocking traffic?
7. Is the AWS Security Group allowing traffic?
8. Is Docker port publishing configured correctly?

Useful command:

```bash
ss -tlnp
```

---

## 12. Key Takeaways

- IP identifies the destination machine or interface.
- Ports identify communication endpoints.
- TCP and UDP have separate port spaces.
- Source ports can be assigned automatically.
- Destination ports identify receiving services.
- Listening does not mean publicly accessible.
- Binding and firewall configuration are separate concepts.
- `ss` is used to inspect network sockets.
- Docker host and container ports can be different.
- Security Groups control allowed network traffic.

---

## 13. Real-World Relevance

These concepts are essential for:

- Docker port mapping
- AWS EC2 Security Groups
- Application Load Balancers
- API deployment
- Database connectivity
- Network troubleshooting
- NAT and PAT
- Kubernetes Services
