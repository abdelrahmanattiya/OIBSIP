# Task 1: Network Scanning with Nmap

## Objective
Perform a network scan using Nmap to identify open ports and running services on a local virtual machine, then analyze the findings from a security perspective.

## Tools and Environment
- **Operating System:** Kali Linux
- **Virtualization:** Oracle VirtualBox
- **Scanning Tool:** Nmap 7.991
- **Target IP:** 127.0.0.1 (Localhost)

## What is Nmap?
Nmap (Network Mapper) is an open-source network scanning tool used to discover hosts, identify open ports, detect running services, and gather information about operating systems.

## Why is Network Scanning Important?
Network scanning helps security analysts:
- Discover open ports and running services.
- Identify potentially exposed services.
- Detect unnecessary network access points.
- Understand the attack surface of a system.
- Identify potential security risks and improve system security.

## Installation Steps

Nmap was installed and updated on Kali Linux using the following commands:

**1. Update package lists:**
```bash
sudo apt update
```

**2. Install Nmap:**
```bash
sudo apt install nmap -y
```

**3. Verify the installation:**
```bash
nmap --version
```

## Scanning Process

The target used for this task was the local machine (127.0.0.1).

### 1. Basic Scan
```bash
nmap 127.0.0.1
```
Used to identify open and closed TCP ports on the target.

### 2. Service Version Detection
```bash
nmap -sV 127.0.0.1
```
Used to identify services and their version information.

### 3. OS Detection
```bash
sudo nmap -O 127.0.0.1
```
Used to attempt to identify the target operating system.

## Key Findings

A temporary Python HTTP server was created locally on TCP port 8000 for testing.

- **Port:** 8000/TCP
- **Service:** HTTP
- **Detected Version:** SimpleHTTPServer 0.6 (Python 3.14.7)
- **OS Detection:** Nmap could not identify an exact operating system match.

The HTTP server was bound to 127.0.0.1, meaning it was accessible only from the local machine.

Detailed scan outputs and security analysis are provided in `nmap_scan_results.txt`.

## Screenshots

Screenshots of the Nmap installation and scanning results are available in the `screenshots/` directory.

## Ethical Considerations

Network scanning must only be performed on systems that you own or have explicit permission to test.

For this task, all scans were performed against a local Kali Linux virtual machine. No external or production systems were scanned.

Always obtain authorization before performing network scans, and use the results responsibly.

## Conclusion

This task provided practical experience with Nmap, including basic port scanning, service version detection, and operating system detection. The results demonstrate how network scanning can help identify exposed services and assess potential security risks.

