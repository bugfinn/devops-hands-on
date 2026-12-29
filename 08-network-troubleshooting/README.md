# 08 - Network Troubleshooting

## What is network troubleshooting?

Network troubleshooting is the process of identifying and resolving connectivity or communication problems.

Instead of randomly changing configurations, troubleshooting should be performed layer by layer.

## Troubleshooting workflow

```text
Local network interface
         |
Default gateway
         |
Internet connectivity
         |
DNS resolution
         |
Application and port
```

## Important troubleshooting commands

### ip

```bash
ip -br addr
ip route
```

Used to inspect:

- Network interfaces
- IP addresses
- Default gateway
- Network routes

### ping

```bash
ping -c 4 8.8.8.8
```

Tests IP connectivity using ICMP echo requests.

The `-c 4` option limits the test to four requests.

Note: Ping failure does not always indicate network failure because ICMP can be blocked.

### dig

```bash
dig google.com
```

Used to troubleshoot DNS resolution and inspect returned DNS records.

### traceroute

```bash
traceroute google.com
```

Displays intermediate network hops towards a destination.

Some routers may not respond to probes.

### ss

```bash
ss -tuln
```

Displays listening TCP and UDP sockets.

Options:

| Option | Purpose |
|---|---|
| -t | TCP |
| -u | UDP |
| -l | Listening sockets |
| -n | Numeric addresses and ports |

### curl

```bash
curl -I https://example.com
```

Tests HTTP or HTTPS connectivity and requests response headers.

### nc

```bash
nc -vz example.com 443
```

Tests whether a TCP connection can be established with a destination port.

Options:

- -v: Verbose output.
- -z: Connection testing without application data.

## Common troubleshooting scenarios

### IP connectivity works but DNS fails

Test IP connectivity:

```bash
ping -c 4 8.8.8.8
```

Test DNS:

```bash
dig google.com
```

If IP connectivity works but DNS resolution fails, investigate DNS configuration and resolver connectivity.

### Application is not responding

Check listening ports:

```bash
ss -tuln
```

Test a local application:

```bash
curl http://127.0.0.1:3000
```

If the application works locally but not remotely, investigate:

- Binding address
- Firewall
- Security Group
- Routing
- Public accessibility

### EC2 cannot access the internet

Investigate:

- Instance IP configuration
- Subnet route table
- Internet Gateway
- NAT Gateway
- Security Group outbound rules
- Network ACL
- DNS configuration

## Key takeaways

- Troubleshoot layer by layer.
- Check local networking before external networking.
- Use ping for IP connectivity testing.
- Use dig for DNS troubleshooting.
- Use traceroute to inspect network paths.
- Use ss to inspect listening ports.
- Use curl to test HTTP services.
- Use nc to test TCP port connectivity.
- Diagnose the problem before changing configuration.