
Task 8: Capture Network Traffic with Wireshark

1. Objective

The objective of this task is to capture and analyze live network traffic using Wireshark.

The experiment focuses on analyzing HTTP requests, DNS queries, and TCP communication to understand how network protocols work and identify potential security risks.

2. Tools Used

Wireshark 4.6.6

Kali Linux

Windows

Python HTTP Server

nslookup

3. Environment

Operating System: Kali Linux

Virtualization: VirtualBox

Network Interface: eth0

Kali Linux IP: 192.168.1.198

Windows Host IP: 192.168.1.192

4. Traffic Capture

Wireshark was used to capture live network traffic through the eth0 interface.

The captured traffic was saved in the following file:

wireshark_capture.pcap

The capture includes HTTP, DNS, and TCP packets generated during the experiment.

5. HTTP Traffic Analysis

A local Python HTTP server was started on port 8000:

python3 -m http.server 8000 --bind 192.168.1.198

The server was accessed from the Windows machine using its IP address.

Wireshark was used to analyze HTTP traffic using the display filter:

http

The captured packets included HTTP GET requests.

The analysis showed information such as:

Source and destination IP addresses.

HTTP request method.

Host information.

User-Agent header.

Security Observation

HTTP traffic is transmitted without encryption. Therefore, information such as HTTP headers and request contents may be visible to anyone who can monitor the traffic.

6. DNS Traffic Analysis

DNS traffic was generated using the following commands:

nslookup example.com

nslookup google.com

The following Wireshark display filter was applied:

dns

The captured packets showed DNS queries and responses.

The DNS A record is used to retrieve the IPv4 address associated with a domain name.

7. TCP Three-Way Handshake Analysis

TCP traffic was analyzed using the display filter:

tcp

A TCP connection was identified through its three-way handshake:

SYN: The client requests to establish a connection.

SYN-ACK: The server acknowledges the request.

ACK: The client confirms the connection.

After these three steps, the TCP connection is established and data transmission can begin.

8. HTTP vs HTTPS

HTTP does not encrypt transmitted data, making it vulnerable to network eavesdropping.

HTTPS uses TLS encryption to protect information during transmission and helps prevent unauthorized parties from reading sensitive data.

9. Screenshots

The screenshots folder contains evidence of the practical work:

HTTP traffic analysis.

DNS queries and responses.

TCP three-way handshake.

Wireshark packet capture.

10. Files Included

wireshark_capture.pcap: Captured network traffic.

screenshots/: Screenshots documenting the analysis.

README.md: Task documentation.

11. Conclusion

This task provided practical experience in capturing and analyzing network traffic using Wireshark.

The experiment demonstrated how HTTP, DNS, and TCP protocols operate and highlighted the importance of encryption in network security.
