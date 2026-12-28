# TCP/IP and OSI Models

## 1. Networking Protocols

A networking protocol defines rules that devices and applications follow to communicate.

Different protocols solve different communication problems.

| Protocol | Purpose |
|---|---|
| HTTP | Exchange web requests and responses |
| TCP | Reliable, ordered byte-stream transport |
| UDP | Connectionless datagram transport |
| IP | Network addressing and routing |
| Ethernet | Communication over local Ethernet links |
| DNS | Domain-name resolution |

Networking responsibilities are divided into layers so that different functions can work together.

## 2. OSI Model

OSI stands for Open Systems Interconnection.

It is a seven-layer reference model used to understand networking functions.

| Layer | Name | Responsibility |
|---|---|---|
| 7 | Application | Application-level network services |
| 6 | Presentation | Data representation and encoding |
| 5 | Session | Communication session management |
| 4 | Transport | End-to-end transport |
| 3 | Network | Logical addressing and routing |
| 2 | Data Link | Local link delivery |
| 1 | Physical | Transmission of bits as physical signals |

### Application Layer

Provides networking services used by applications.

Examples:

- HTTP
- DNS
- SMTP

### Presentation Layer

Handles data representation functions.

Examples:

- Encoding
- Data formatting
- Encryption and decryption functions

### Session Layer

Concerned with establishing, managing and terminating communication sessions.

### Transport Layer

Handles end-to-end transport between endpoints.

Main protocols:

- TCP
- UDP

### Network Layer

Handles logical addressing and routing.

Examples:

- IPv4
- IPv6
- ICMP

Routers primarily operate at this layer.

### Data Link Layer

Handles communication over local network links.

Examples:

- Ethernet
- MAC addresses
- Ethernet frames

Ethernet switches primarily forward frames at this layer.

### Physical Layer

Handles transmission of bits using physical signals.

Examples:

- Electrical signals
- Fiber-optic light signals
- Wireless radio signals

## 3. TCP/IP Model

The TCP/IP model is commonly represented using four layers.

| Layer | Responsibility | Examples |
|---|---|---|
| Application | Application-level communication | HTTP, DNS |
| Transport | End-to-end transport | TCP, UDP |
| Internet | Addressing and routing | IP, ICMP |
| Network Access | Local link transmission | Ethernet, Wi-Fi |

### OSI and TCP/IP Comparison

| OSI | TCP/IP |
|---|---|
| Application | Application |
| Presentation | Application |
| Session | Application |
| Transport | Transport |
| Network | Internet |
| Data Link | Network Access |
| Physical | Network Access |

OSI is a reference model, while TCP/IP describes the practical internet protocol architecture.

## 4. Network Ports

A port is a logical transport endpoint number.

IP addresses identify network-layer addresses, while ports help identify transport endpoints used by services.

Common ports:

| Service | Common port |
|---|---|
| SSH | 22 |
| HTTP | 80 |
| HTTPS | 443 |
| PostgreSQL | 5432 |
| Redis | 6379 |

Example:

```text
127.0.0.1:8000
```

- `127.0.0.1`: IP address.
- `8000`: Port number.

A service listening on `0.0.0.0` listens on all available IPv4 addresses in its network namespace, subject to network access controls.

## 5. TCP

TCP stands for Transmission Control Protocol.

It provides reliable, ordered byte-stream transport.

TCP uses mechanisms including:

- Sequence numbers
- Acknowledgements
- Retransmissions
- Ordered delivery
- Flow control
- Congestion control

TCP commonly supports:

- SSH connections
- HTTP/1.1 and HTTP/2
- Database connections
- File transfers

TCP reliability does not mean packets can never be lost. TCP handles missing data through transport mechanisms while the connection remains viable.

## 6. TCP Three-Way Handshake

TCP establishes a connection using three steps:

```text
Client                  Server
   |                       |
   |--------- SYN -------->|
   |<------ SYN-ACK -------|
   |--------- ACK -------->|
   |                       |
   | Connection established|
```

| Step | Purpose |
|---|---|
| SYN | Initiate sequence synchronization |
| SYN-ACK | Synchronize and acknowledge |
| ACK | Acknowledge server's sequence |

After connection establishment, application data can be exchanged.

## 7. UDP

UDP stands for User Datagram Protocol.

UDP provides connectionless datagram transport.

UDP does not provide TCP's built-in guarantees for:

- Delivery
- Ordering
- Retransmission
- Duplicate protection

UDP has lower protocol overhead and is commonly used when applications do not require TCP's transport behavior.

Examples:

- DNS queries
- Real-time communication
- Streaming applications
- HTTP/3 through QUIC

Applications using UDP may implement their own reliability mechanisms.

## 8. TCP vs UDP

| TCP | UDP |
|---|---|
| Connection-oriented | Connectionless |
| Reliable ordered byte stream | Independent datagrams |
| Built-in retransmission | No built-in retransmission |
| Flow and congestion control | No TCP-style flow control |
| More protocol overhead | Lower protocol overhead |
| Common for SSH and databases | Common for DNS and real-time traffic |

## 9. Encapsulation and Decapsulation

Encapsulation is the process of adding protocol information to data as it moves through networking layers.

Simplified example:

```text
Application data
       ↓
TCP segment
       ↓
IP packet
       ↓
Ethernet frame
       ↓
Network transmission
```

Decapsulation is the process of receiving and processing corresponding protocol information at the receiving endpoint.

Ethernet link-layer framing can change as IP packets travel through routers.

## 10. Networking Data Units

| Layer | Data unit |
|---|---|
| Application | Data or message |
| TCP Transport | Segment |
| UDP Transport | Datagram |
| Network | Packet |
| Data Link | Frame |
| Physical | Bits |

## 11. Inspecting Network Sockets

The `ss` command displays socket statistics.

```bash
ss
```

Display TCP sockets:

```bash
ss -t
```

Display listening TCP sockets:

```bash
ss -tln
```

Display UDP sockets:

```bash
ss -uan
```

| Option | Meaning |
|---|---|
| `-t` | TCP sockets |
| `-u` | UDP sockets |
| `-l` | Listening sockets |
| `-a` | All sockets of the selected type |
| `-n` | Numerical addresses and ports |

Common TCP states:

| State | Meaning |
|---|---|
| LISTEN | Waiting for incoming TCP connections |
| ESTAB | Established TCP connection |
| SYN-SENT | Connection initiation in progress |
| TIME-WAIT | Waiting after connection termination |

## 12. Practical Local HTTP Experiment

Start a temporary HTTP server:

```bash
python3 -m http.server 8000 --bind 127.0.0.1
```

Inspect the listening TCP socket in another terminal:

```bash
ss -tln
```

Send a local HTTP request:

```bash
curl http://127.0.0.1:8000/
```

Inspect detailed request and response information:

```bash
curl -v http://127.0.0.1:8000/
```

Stop the temporary server using:

```text
Ctrl+C
```

Verify that the listening socket is no longer present:

```bash
ss -tln
```

### Practical Communication Flow

```text
curl client
     |
     | HTTP over TCP
     |
     v
127.0.0.1:8000
     |
     v
Python HTTP server
```

- HTTP defines the request and response format.
- TCP transports application data.
- IP provides network addressing.
- The socket identifies the communication endpoint.

## 13. DevOps and Cloud Relevance

These concepts are important for:

- AWS EC2 connectivity
- AWS security group rules
- Docker networking
- Container port publishing
- Load balancers
- API communication
- Database connections
- SSH troubleshooting
- Service availability investigation

Examples:

```text
SSH   → TCP port 22
HTTP  → TCP port 80
HTTPS → TCP port 443 (HTTP/1.1 and HTTP/2)
```

An application listening on a port is not automatically accessible externally. Routing, firewall rules and network configuration must also permit access.

## 14. Practical Commands Executed

```bash
ss -t
ss -tln
ss -uan
python3 -m http.server 8000 --bind 127.0.0.1
curl http://127.0.0.1:8000/
curl -v http://127.0.0.1:8000/
```

## Key Takeaways

- Protocols define communication rules.
- OSI divides networking into seven conceptual layers.
- TCP/IP describes the practical internet protocol architecture.
- TCP provides reliable, ordered byte-stream transport.
- UDP provides connectionless datagram transport.
- IP handles addressing and routing.
- Ports identify transport endpoints.
- Encapsulation adds protocol information.
- Decapsulation processes corresponding information at the receiver.
- `ss` inspects network sockets.
- HTTP defines web communication while TCP commonly transports it.
