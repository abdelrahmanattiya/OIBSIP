# Task 8: Capture Network Traffic with Wireshark

## Objective
The objective of this task is to capture live network traffic using Wireshark, apply display filters, analyze different network protocols, and identify potential security risks in unencrypted communication.

## Tools & Technologies
- Kali Linux
- Wireshark 4.6.6
- Windows
- Oracle VirtualBox
- Python HTTP Server

## Lab Environment
The experiment was performed in a controlled virtual lab environment.

| Component | Details |
|---|---|
| Attacker / Client Machine | Windows |
| Server Machine | Kali Linux |
| Network Interface | eth0 |
| Kali Linux IP | 192.168.1.198 |
| Windows IP | 192.168.1.192 |
| HTTP Server Port | 8000 |

## 1. Live Traffic Capture
Wireshark was used to capture live network traffic through the `eth0` interface.

A capture session was started while generating network traffic between the Windows host and Kali Linux virtual machine.

## 2. HTTP Traffic Analysis

A Python HTTP server was started on Kali Linux:

```bash
python3 -m http.server 8000 --bind 192.168.1.198
```

The server was accessed from Windows using:

```text
http://192.168.1.198:8000
```

Wireshark was used to inspect the HTTP traffic.

**Display Filter:**
```text
http
```

The captured HTTP request included:
- GET request method
- Host information
- HTTP headers
- User-Agent information

### Security Observation
HTTP transmits data without encryption. This means that information such as request headers and page content may be visible to anyone able to capture the traffic.

Sensitive information should never be transmitted over unencrypted HTTP.

## 3. DNS Traffic Analysis

DNS traffic was generated using:

```bash
nslookup example.com
nslookup google.com
```

**Display Filter:**
```text
dns
```

The captured packets showed DNS queries and responses.

DNS translates domain names into IP addresses. For example, an A record is used to retrieve an IPv4 address associated with a domain name.

## 4. TCP Three-Way Handshake

TCP traffic was inspected using:

**Display Filter:**
```text
tcp
```

The TCP three-way handshake consists of three steps:

1. **SYN:** The client requests to establish a connection.
2. **SYN-ACK:** The server acknowledges the request.
3. **ACK:** The client confirms the connection.

After these three steps, the TCP connection is established and data transfer can begin.

## 5. HTTP vs HTTPS

| HTTP | HTTPS |
|---|---|
| Data is transmitted without encryption. | Data is encrypted using TLS. |
| Traffic can be inspected in readable form. | Application data is protected from ordinary packet inspection. |
| Less secure for sensitive information. | Provides confidentiality and helps protect data integrity. |

HTTPS helps prevent attackers from reading or modifying application data during transmission.

## 6. Security Observations

During the experiment, the following observations were made:

- HTTP requests can expose readable information such as request methods and headers.
- DNS queries reveal the domain names being requested.
- TCP uses a three-way handshake before establishing a connection.
- Wireshark provides useful visibility into network communication and troubleshooting.
- Encryption is important for protecting sensitive information during transmission.

## 7. Glossary

| Term | Definition |
|---|---|
| Packet | A small unit of data transmitted across a network. |
| Protocol | A set of rules that governs communication between network devices. |
| Port | A logical communication endpoint used to identify a service or application. |
| Payload | The actual data carried inside a network packet. |
| Handshake | The process used by two devices to establish a communication connection. |

## 8. Screenshots

The `screenshots` folder contains evidence of the practical work:

| Screenshot | Description |
|---|---|
| 01-http-traffic.png | Captured HTTP traffic and request details. |
| 02-dns-analysis.png | DNS queries and responses. |
| 03-tcp-handshake.png | TCP SYN, SYN-ACK, and ACK packets. |
| 04-live-capture.png | Wireshark live traffic capture. |

## 9. Project Files

```text
CyberSecurity-Intermediate-Task8-Wireshark/
│
├── README.md
├── wireshark_capture.pcap
├── demo-video-link.txt
│
└── screenshots/
    ├── 01-http-traffic.png
    ├── 02-dns-analysis.png
    ├── 03-tcp-handshake.png
    └── 04-live-capture.png
```

## Conclusion

This task provided practical experience in capturing and analyzing network traffic using Wireshark.

The experiment demonstrated how HTTP, DNS, and TCP protocols work, how to apply display filters, and why encryption is essential for secure network communication.

**Task Status: Completed**
