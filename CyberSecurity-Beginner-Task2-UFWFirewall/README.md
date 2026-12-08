# Task 2: Basic Firewall Configuration with UFW

## 1. Objective
The objective of this task is to configure a Linux firewall using UFW (Uncomplicated Firewall) to control incoming and outgoing network traffic.

## 2. Tools Used
- Kali Linux
- UFW (Uncomplicated Firewall)

## 3. Firewall Rules

The following firewall rules were configured:

| Port | Protocol | Action | Purpose |
|------|----------|--------|---------|
| 22 | TCP | Allow | Allow SSH remote administration |
| 80 | TCP | Deny | Block incoming HTTP traffic |
| 443 | TCP | Allow | Allow secure HTTPS traffic |
| 8080 | TCP | Deny | Block incoming traffic on port 8080 |

## 4. Default Firewall Policies
- Incoming traffic: Denied
- Outgoing traffic: Allowed

## 5. Configuration Script

The `ufw_configuration.sh` script automatically applies the firewall rules and enables UFW.

### How to Run

```bash
chmod +x ufw_configuration.sh
sudo ./ufw_configuration.sh
```

## 6. Verification

The firewall status was verified using:

```bash
sudo ufw status verbose
```

The output confirmed that UFW was active and all four firewall rules were applied successfully.

## 7. Testing

The firewall was tested from a Windows host on the same private network.

A Python HTTP server was started on Kali Linux using port 8080:

```bash
python3 -m http.server 8080 --bind 192.168.1.198
```

## 8. Security Notes

- **SSH (Port 22):** Allows remote system administration.
- **HTTP (Port 80):** Denies unencrypted web traffic.
- **HTTPS (Port 443):** Allows secure web traffic.
- **Port 8080:** Blocks incoming connections to this port.

Firewall testing should only be performed on systems and networks that you own or have permission to test.
