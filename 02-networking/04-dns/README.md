# DNS (Domain Name System)

## 1. What is DNS?

DNS stands for Domain Name System.

It translates human-readable domain names into IP addresses and provides other domain-related information.

Examples:

```text
example.com → IP address
github.com  → IP address
```

DNS allows users to access services using domain names instead of remembering IP addresses.

DNS resolution and application connectivity are separate processes.

---

## 2. How DNS Works

A simplified DNS resolution process:

```text
Client
  ↓
Recursive DNS Resolver
  ↓
Root DNS Server
  ↓
TLD DNS Server
  ↓
Authoritative DNS Server
  ↓
DNS Answer
```

### Step-by-Step

1. The client queries a DNS resolver.
2. The resolver checks its cache.
3. If required, the resolver queries a root DNS server.
4. The root server provides a referral to the relevant TLD server.
5. The TLD server provides a referral to the authoritative DNS server.
6. The authoritative server provides the requested DNS record.
7. The resolver returns the answer to the client.
8. The client uses the resolved IP address to establish a network connection.

Cached answers can avoid repeating the entire resolution process.

---

## 3. DNS Components

### Recursive DNS Resolver

- Finds DNS answers on behalf of clients.
- Can cache DNS responses.
- Queries other DNS servers when necessary.

### Root DNS Server

- Provides information about TLD DNS servers.
- Usually returns referrals rather than final website IP addresses.

### TLD DNS Server

TLD means Top-Level Domain.

Examples:

```text
.com
.org
.pk
.io
```

TLD servers provide referrals to authoritative name servers.

### Authoritative DNS Server

- Stores authoritative DNS records for a domain.
- Provides answers for records in its DNS zone.

---

## 4. Common DNS Records

| Record | Purpose | Example |
|---|---|---|
| A | IPv4 address | 192.0.2.10 |
| AAAA | IPv6 address | 2001:db8::10 |
| CNAME | Hostname alias | www.example.com |
| MX | Mail exchange server | mail.example.com |
| TXT | Text and verification | SPF |
| NS | Authoritative name servers | ns1.example.net |
| SOA | DNS zone information | Serial and timers |

The example IP addresses are reserved for documentation.

### A Record

Maps a hostname to an IPv4 address.

```text
api.example.com → 192.0.2.10
```

### AAAA Record

Maps a hostname to an IPv6 address.

```text
example.com → 2001:db8::10
```

### CNAME Record

Creates an alias to another hostname.

```text
www.example.com → example.com
```

### MX Record

Identifies mail exchange servers for a domain.

MX records also contain a preference value. Lower values indicate higher preference.

### TXT Record

Stores text information.

Common uses:

- Domain verification
- SPF configuration
- Email authentication

### NS Record

Identifies authoritative name servers for a domain.

### SOA Record

Contains administrative and operational DNS zone information.

---

## 5. DNS Caching and TTL

TTL means Time To Live.

It specifies how long a DNS answer can be cached.

Example:

```text
api.example.com → 192.0.2.10
TTL: 300 seconds
```

300 seconds equals 5 minutes.

### Low TTL

- Faster cache expiration.
- Potentially more DNS queries.
- Useful before planned migrations.

### High TTL

- Longer cache lifetime.
- Fewer DNS queries.
- Useful for relatively stable services.

DNS changes are not necessarily visible immediately because previously cached answers may still exist.

---

## 6. DNS Transport

Traditional DNS commonly uses:

| Transport | Port |
|---|---:|
| UDP | 53 |
| TCP | 53 |

UDP is commonly used for DNS queries.

TCP is also used for DNS queries and zone transfers.

Encrypted DNS alternatives include:

- DNS over TLS (DoT)
- DNS over HTTPS (DoH)

---

## 7. Practical Commands

### Resolve IPv4 Using System Name Resolution

```bash
getent ahostsv4 example.com
```

| Command | Purpose |
|---|---|
| getent | Retrieve system database information |
| ahostsv4 | IPv4 address lookup |
| example.com | Target domain |

### Check Whether dig Is Installed

```bash
command -v dig
```

### Query an A Record

```bash
dig example.com A
```

The output can include:

- Question section
- Answer section
- DNS server
- Query time
- TTL

### Get Short Output

```bash
dig +short example.com A
```

### Query IPv6

```bash
dig +short example.com AAAA
```

### Query MX Records

```bash
dig +short gmail.com MX
```

### Query Name Servers

```bash
dig +short example.com NS
```

### Query TXT Records

```bash
dig +short example.com TXT
```

### Query a Specific DNS Resolver

Cloudflare Public DNS:

```bash
dig @1.1.1.1 example.com A
```

Google Public DNS:

```bash
dig @8.8.8.8 example.com A
```

### Trace DNS Resolution

```bash
dig +trace example.com
```

This traces iterative DNS resolution from root servers toward authoritative servers.

Network configuration may affect whether the trace succeeds.

---

## 8. DNS vs Application Connectivity

DNS lookup:

```bash
dig +short example.com A
```

HTTP connectivity:

```bash
curl -I https://example.com
```

DNS resolution can succeed while application connectivity fails.

Possible reasons:

- Server downtime
- Firewall restrictions
- Incorrect application port
- TLS errors
- Application failure

---

## 9. AWS Route 53

Amazon Route 53 is an AWS DNS service.

It can provide authoritative DNS records for domains and route DNS queries toward supported endpoints.

Common use cases:

- Custom application domains
- Application Load Balancers
- CloudFront distributions
- DNS failover
- Domain routing

### Route 53 Alias Records

Alias records are an AWS Route 53-specific feature.

They can reference supported AWS resources such as Application Load Balancers and CloudFront distributions.

Alias records are not standard DNS record types.

---

## 10. DNS Troubleshooting

Example troubleshooting process:

### Step 1: Check DNS Resolution

```bash
dig +short api.example.com
```

### Step 2: Check Application Connectivity

```bash
curl -I https://api.example.com
```

### Step 3: Check Server Listening Ports

Run on the target server:

```bash
ss -tlnp
```

### Step 4: Check Network Access

Verify:

- Destination IP
- Application port
- Bind address
- OS firewall
- AWS Security Groups
- Load balancer configuration

---

## 11. Key Takeaways

- DNS resolves domain names and provides other domain information.
- Recursive resolvers find DNS answers.
- Authoritative servers provide authoritative DNS records.
- Root and TLD servers provide referrals.
- A records represent IPv4 addresses.
- AAAA records represent IPv6 addresses.
- CNAME records reference another hostname.
- MX records identify mail servers.
- TXT records store text information.
- TTL controls DNS cache lifetime.
- Traditional DNS uses UDP and TCP port 53.
- `dig` is used for DNS queries.
- `curl` tests application connectivity.
- DNS resolution and application connectivity are separate.
- Route 53 can manage DNS for AWS-hosted applications.

---

## 12. Real-World Relevance

DNS knowledge is essential for:

- AWS Route 53
- Custom domains
- API deployment
- Load balancers
- SSL/TLS configuration
- CloudFront
- Email configuration
- Server migration
- Application troubleshooting
- Kubernetes service discovery
