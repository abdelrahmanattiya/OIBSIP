# Common Network Security Threats

## 1. Introduction

Network security is essential for protecting organizations, individuals, and digital services from unauthorized access, data theft, and service disruption. As businesses increasingly depend on internet-connected systems, cyber threats continue to evolve in complexity and scale. Network attacks can affect the confidentiality, integrity, and availability of information, potentially causing financial losses, reputational damage, and operational downtime. Understanding common network security threats and implementing effective mitigation strategies are therefore important responsibilities for every network administrator.

---

## 2. Denial of Service (DoS) and Distributed Denial of Service (DDoS) Attacks

### 2.1 How the Attack Works

A Denial of Service (DoS) attack attempts to make a network service or system unavailable by overwhelming it with excessive traffic or requests.

A Distributed Denial of Service (DDoS) attack uses multiple compromised devices, often called a botnet, to generate traffic against a single target simultaneously.

Common types include:

- **Volumetric Attacks:** Consume available network bandwidth with large amounts of traffic.
- **Protocol Attacks:** Exploit weaknesses in network protocols or connection-handling mechanisms.
- **Application-Layer Attacks:** Overload web applications by sending large numbers of seemingly legitimate requests.

### 2.2 Real-World Example

**GitHub DDoS Attack (February 2018)**

On February 28, 2018, GitHub experienced a major DDoS attack that temporarily affected the availability of its website.

The attack used Memcached amplification, in which publicly accessible Memcached servers generated much larger responses than the original requests.

GitHub worked with its mitigation provider to restore service and reduce the impact of the attack.

### 2.3 Potential Impact

- Website and application downtime.
- Loss of revenue and business productivity.
- Increased infrastructure and recovery costs.
- Reduced customer trust and user satisfaction.
- Disruption of critical online services.

### 2.4 Mitigation Strategies

1. **DDoS Protection Services:** Use specialized services such as cloud-based DDoS protection to detect and filter malicious traffic before it reaches the network.

2. **Rate Limiting and Traffic Filtering:** Configure firewalls, routers, and load balancers to limit excessive requests and filter suspicious traffic.

3. **Network Monitoring and Incident Response:** Monitor traffic patterns, establish normal traffic baselines, and prepare an incident response plan to detect and respond to attacks quickly.

---

## 3. Man-in-the-Middle (MITM) Attacks

### 3.1 How the Attack Works

A Man-in-the-Middle attack occurs when an attacker secretly positions themselves between two communicating parties.

The attacker intercepts communication and may read, modify, or redirect the exchanged information without the victims realizing it.

Common MITM techniques include:

- ARP Spoofing.
- DNS Spoofing.
- Rogue Wi-Fi Access Points.
- SSL/TLS Downgrade Attacks.

### 3.2 Real-World Example

**DigiNotar Certificate Attack (2011)**

In 2011, a fraudulent digital certificate issued through the compromised DigiNotar Certificate Authority was used in attempted Man-in-the-Middle attacks against Google users, primarily in Iran.

The fraudulent certificate allowed attackers to impersonate Google services and potentially intercept encrypted communications.

Google and other browser providers responded by blocking trust in the compromised certificate authority.

### 3.3 Potential Impact

- Theft of usernames and passwords.
- Exposure of confidential information.
- Session hijacking.
- Modification of transmitted data.
- Unauthorized access to user accounts and services.

### 3.4 Mitigation Strategies

1. **Use HTTPS and Strong Encryption:** Ensure sensitive communications use properly configured TLS encryption to protect data in transit.

2. **Secure Network Infrastructure:** Enable protections such as Dynamic ARP Inspection and DHCP Snooping on managed switches where appropriate.

3. **Certificate Validation and User Awareness:** Keep browsers and operating systems updated, validate digital certificates, and never ignore browser security warnings.

---

## 4. IP Spoofing

### 4.1 How the Attack Works

IP Spoofing is a technique in which an attacker modifies the source IP address in network packets to make them appear as if they originated from another device or network.

This technique can be used to hide the attacker's identity, impersonate trusted systems, bypass weak IP-based access controls, or support other attacks such as DDoS.

IP Spoofing is particularly effective in attacks that do not require a complete two-way communication session.

### 4.2 Real-World Example

**GitHub Memcached DDoS Attack (2018)**

The 2018 DDoS attack against GitHub used Memcached amplification.

A key part of this technique involved IP address spoofing. Attackers forged the source IP address in requests sent to exposed Memcached servers, making the servers send their large responses to the victim instead.

This demonstrates how IP spoofing can be used as part of a larger network attack.

### 4.3 Potential Impact

- Hiding the real source of malicious traffic.
- Bypassing weak IP-based authentication controls.
- Supporting reflection and amplification DDoS attacks.
- Impersonating trusted network devices.
- Making incident investigation and traffic tracing more difficult.

### 4.4 Mitigation Strategies

1. **Ingress and Egress Filtering:** Configure routers and firewalls to reject packets with source IP addresses that are not valid for the network from which they originate.

2. **Implement BCP 38:** Apply network ingress filtering based on the Best Current Practice 38 recommendations to reduce the transmission of packets with forged source addresses.

3. **Use Strong Authentication:** Do not rely only on source IP addresses for authentication. Use secure authentication mechanisms and encrypted protocols.

---

## 5. DNS Poisoning and DNS Spoofing

### 5.1 How the Attack Works

The Domain Name System (DNS) translates human-readable domain names into IP addresses.

DNS Poisoning, also known as DNS Cache Poisoning, occurs when an attacker injects false DNS information into a DNS resolver's cache.

As a result, users may be redirected to malicious websites instead of legitimate destinations.

DNS Spoofing can also involve providing forged DNS responses or modifying DNS records to redirect traffic.

### 5.2 Real-World Example

**DNS Infrastructure Tampering Campaign (2018–2019)**

CISA reported malicious activity targeting DNS infrastructure beginning in late 2018.

Attackers compromised accounts that could modify DNS records and changed records such as A, MX, and NS records.

This allowed attackers to redirect legitimate web and email traffic through infrastructure they controlled, creating opportunities to intercept or manipulate communications.

CISA issued guidance encouraging organizations to review DNS records, secure DNS accounts, and monitor changes.

### 5.3 Potential Impact

- Redirecting users to malicious websites.
- Theft of login credentials and sensitive information.
- Email interception and manipulation.
- Distribution of malware.
- Loss of trust in legitimate online services.

### 5.4 Mitigation Strategies

1. **Implement DNSSEC:** Use Domain Name System Security Extensions to provide cryptographic authentication and integrity for DNS data.

2. **Secure DNS Management Accounts:** Enable Multi-Factor Authentication (MFA), use strong passwords, and restrict access to DNS management accounts.

3. **Monitor DNS Records:** Regularly review DNS configurations, monitor unexpected record changes, and use certificate transparency monitoring to identify suspicious certificates associated with organizational domains.

---

## 6. Comparison of Network Security Threats

| Threat | Attack Vector | Who Is at Risk? | Difficulty to Execute | Ease of Mitigation |
|---|---|---|---|---|
| DoS/DDoS | Excessive traffic from one or multiple sources | Websites, businesses, online services, and organizations | Medium to High | Medium |
| MITM | Intercepting communication between two parties | Users, employees, and organizations using network services | Medium | Medium to High |
| IP Spoofing | Forging the source IP address in network packets | Networks, servers, and internet-connected services | Medium | Medium |
| DNS Poisoning/Spoofing | Injecting false DNS information or modifying DNS records | DNS users, organizations, websites, and email services | Medium to High | Medium to High |

**Note:** Difficulty and mitigation ratings are general estimates. Actual difficulty depends on the attacker's capabilities, network architecture, and the security controls already implemented.

---

## 7. Conclusion

Network security threats can affect organizations in different ways, from disrupting service availability to stealing confidential information and redirecting network traffic.

Network administrators should remember three key takeaways:

1. **Implement Defense in Depth:** Use multiple security controls, including firewalls, encryption, access control, and network segmentation, rather than depending on a single security solution.

2. **Monitor Network Activity Continuously:** Regularly analyze network traffic, DNS records, and system logs to identify suspicious behavior before it causes significant damage.

3. **Keep Systems Updated and Prepared:** Apply security patches, enforce strong authentication, and maintain an incident response plan to reduce the impact of potential attacks.

Understanding these threats and applying appropriate mitigation strategies helps organizations build more secure and reliable network environments.

---

## 8. References

1. **Cybersecurity and Infrastructure Security Agency (CISA).** *Understanding and Responding to Distributed Denial of Service (DDoS) Attacks.*

2. **GitHub.** *February 28th DDoS Incident Report.* March 1, 2018.

3. **MITRE ATT&CK.** *Adversary-in-the-Middle (T1557).*

4. **Google Security Blog.** *An Update on Attempted Man-in-the-Middle Attacks.* August 29, 2011.

5. **National Institute of Standards and Technology (NIST).** *Advanced DDoS Mitigation Techniques.*

6. **Cybersecurity and Infrastructure Security Agency (CISA).** *Mitigate DNS Infrastructure Tampering.*

7. **Canadian Centre for Cyber Security.** *Domain Name System (DNS) Tampering.*

8. **NIST.** *Special Publication 800-61: Computer Security Incident Handling Guide.*
