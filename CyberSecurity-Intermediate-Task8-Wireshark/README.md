
Task 8: Capture and Analyze Network Traffic with Wireshark

1. Objective

The objective of this task is to capture and analyze live network traffic using Wireshark.

The task focuses on identifying network protocols, analyzing packet contents, understanding TCP communication, and observing potential security risks related to unencrypted traffic.

2. Tools and Technologies

Wireshark 4.6.6

Kali Linux

Windows

Oracle VirtualBox

Python HTTP Server

nslookup

3. Lab Environment

The practical experiment was performed using Kali Linux running inside VirtualBox and a Windows host machine.

Component

Details

Linux System

Kali Linux

Host System

Windows

Network Interface

eth0

Kali Linux IP

192.168.1.198

Windows IP

192.168.1.192

HTTP Server Port

8000

All traffic was generated within my own lab environment.

4. Network Traffic Capture

Wireshark was used to capture live network packets through the eth0 interface.

The capture included different types of network traffic, including HTTP, DNS, and TCP.

The following display filters were used:

Protocol

Wireshark Display Filter

HTTP

http

DNS

dns

TCP

tcp

The captured traffic was saved as:

wireshark_capture.pcap

5. HTTP Traffic Analysis

A local Python HTTP server was created on Kali Linux using the following command:

python3 -m http.server 8000 --bind 192.168.1.198

The server was accessed from the Windows machine using:

http://192.168.1.198:8000

The HTTP display filter was applied in Wireshark to identify HTTP requests.

The captured traffic included HTTP GET requests.

The following information was observed:

Source and destination IP addresses.

Source and destination ports.

HTTP request method (GET).

Host header.

User-Agent information.

Security Observation

HTTP traffic is transmitted without encryption. This means that information such as request headers and page contents may be visible to anyone who can capture the network traffic.

6. DNS Traffic Analysis

DNS traffic was generated using the nslookup command.

The following commands were executed:

nslookup example.com
nslookup google.com

The dns display filter was then applied in Wireshark.

The captured packets showed DNS queries and DNS responses.

DNS Record Types

A Record: Maps a domain name to an IPv4 address.

AAAA Record: Maps a domain name to an IPv6 address.

MX Record: Identifies mail servers associated with a domain.

CNAME Record: Maps an alias to another domain name.

During the analysis, DNS queries and responses were identified, demonstrating how DNS helps devices resolve domain names into IP addresses.

7. TCP Three-Way Handshake Analysis

TCP traffic was analyzed using the following display filter:

tcp

A TCP connection was identified through its Three-Way Handshake.

The handshake consists of three steps:

1. SYN

The client sends a SYN packet to request a TCP connection.

2. SYN-ACK

The server responds with a SYN-ACK packet to acknowledge the request.

3. ACK

The client sends an ACK packet to confirm the connection.

After these three steps, the TCP connection is established and data transmission can begin.

8. HTTP vs HTTPS: Security Comparison

HTTP

Does not encrypt transmitted data.

Information can be visible when network traffic is captured.

Vulnerable to eavesdropping.

HTTPS

Uses TLS encryption to protect transmitted data.

Helps prevent unauthorized parties from reading sensitive information.

Provides a more secure communication channel.

Security Conclusion

HTTPS is recommended for websites and applications that exchange sensitive information because it protects data during transmission.

9. Security Observations

During this practical experiment, the following observations were made:

Wireshark can capture and inspect live network traffic.

HTTP requests can expose readable information such as request headers.

DNS queries reveal the domain names being requested.

TCP uses a Three-Way Handshake before establishing a connection.

Network packet analysis helps identify communication patterns and potential security weaknesses.

10. Screenshots and Evidence

The screenshots folder contains the following evidence:

Screenshot

Description

01-http-traffic.png

HTTP traffic and GET request analysis

02-dns-analysis.png

DNS queries and responses

03-tcp-handshake.png

TCP Three-Way Handshake

04-live-capture.png

Wireshark packet capture

11. Project Files

CyberSecurity-Beginner-Task8-Wireshark/
│
├── README.md
├── wireshark_capture.pcap
│
└── screenshots/
    ├── 01-http-traffic.png
    ├── 02-dns-analysis.png
    ├── 03-tcp-handshake.png
    └── 04-live-capture.png

12. Conclusion

This task provided practical experience in capturing and analyzing network traffic using Wireshark.

Through this experiment, I learned how to identify HTTP requests, analyze DNS queries and responses, and understand the TCP Three-Way Handshake.

I also explored the security risks of unencrypted HTTP traffic and the importance of HTTPS encryption in protecting network communications.

Task Status: Completed
