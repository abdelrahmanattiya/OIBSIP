# Common Network Security Threats
### Research Report | Cyber Security Internship

## 1. Introduction

Network security plays a critical role in protecting organizations, individuals, and digital services from cyberattacks. As businesses increasingly depend on interconnected systems and internet-based services, network threats continue to evolve in complexity and impact. These attacks can compromise the confidentiality, integrity, and availability of information, resulting in financial losses, service disruption, data theft, and reputational damage. Understanding common network security threats, how they operate, and how to mitigate them is essential for network administrators and cybersecurity professionals. This report examines four major network threats: DoS/DDoS attacks, Man-in-the-Middle attacks, IP Spoofing, and DNS Poisoning/Spoofing.

---

## 2. Denial of Service (DoS) and Distributed Denial of Service (DDoS) Attacks

### 2.1 How the Attack Works

A Denial of Service (DoS) attack attempts to make a network service, server, or application unavailable by overwhelming it with excessive traffic or requests.

A Distributed Denial of Service (DDoS) attack uses multiple sources, often compromised devices forming a botnet, to generate traffic against a target simultaneously.

The main categories include:

- **Volumetric Attacks:** Consume available network bandwidth with large amounts of traffic.
- **Protocol Attacks:** Exploit weaknesses in network protocols or connection-handling mechanisms.
- **Application-Layer Attacks:** Overload web applications by sending large numbers of seemingly legitimate requests.

The main objective is to prevent legitimate users from accessing the targeted service.

### 2.2 Real-World Example: GitHub DDoS Attack (2018)

On February 28, 2018, GitHub experienced a major DDoS attack that temporarily affected the availability of its website.

The attack used Memcached amplification. Attackers abused publicly accessible Memcached servers to generate large responses directed toward GitHub.

The technique involved IP address spoofing, allowing the attackers to make the servers send their responses to the victim's IP address.

GitHub worked with its mitigation provider to redirect and filter malicious traffic and restore service.

### 2.3 Potential Impact

- Website and application downtime.
- Loss of revenue and business productivity.
- Increased infrastructure and recovery costs.
- Reduced customer trust and user satisfaction.
- Disruption of critical online services.

### 2.4 Mitigation Strategies

1. **DDoS Protection Services:** Use specialized cloud-based DDoS protection services to detect and filter malicious traffic before it reaches the organization's infrastructure.

2. **Rate Limiting and Traffic Filtering:** Configure firewalls, routers, and load balancers to limit excessive requests and filter suspicious traffic.

3. **Network Monitoring and Incident Response:** Monitor traffic patterns, establish normal traffic baselines, and maintain an incident response plan to detect and respond to attacks quickly.

---

## 3. Man-in-the-Middle (MITM) Attacks

### 3.1 How the Attack Works

A Man-in-the-Middle (MITM) attack occurs when an attacker positions themselves between two communicating parties and intercepts their communication without their knowledge.

The attacker may monitor, capture, modify, or redirect the exchanged information.

Common techniques include:

- **ARP Spoofing:** Sending forged ARP messages to associate the attacker's MAC address with another device's IP address.
- **DNS Spoofing:** Providing false DNS information to redirect users to malicious destinations.
- **Rogue Wi-Fi Access Points:** Creating fake wireless networks to intercept users' traffic.
- **SSL/TLS Downgrade Attacks:** Attempting to force communication to use weaker security settings.

### 3.2 Real-World Example: DigiNotar Certificate Attack (2011)

In 2011, a fraudulent digital certificate issued through the compromised DigiNotar Certificate Authority was used in attempted Man-in-the-Middle attacks against Google users, primarily in Iran.

The fraudulent certificate could allow an attacker to impersonate Google services and intercept communications that users believed were secure.

Google and other browser providers responded by rejecting trust in the compromised certificate authority and protecting users against the fraudulent certificate.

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

This technique can be used to hide the attacker's actual source, impersonate trusted systems, bypass weak IP-based access controls, or support other attacks such as reflection and amplification DDoS attacks.

IP Spoofing is particularly useful in attacks that do not require a complete two-way communication session.

### 4.2 Real-World Example: IP Spoofing in the GitHub DDoS Attack (2018)

The 2018 DDoS attack against GitHub is also an example of how IP Spoofing can support a larger network attack.

Attackers sent requests to exposed Memcached servers using forged source IP addresses.

The servers then sent their much larger responses to GitHub instead of the original request source.

This technique is known as a reflection and amplification attack. It demonstrates how IP Spoofing can be used to redirect unwanted traffic toward a victim and increase the impact of a DDoS attack.

**Important:** IP Spoofing was one component of the DDoS technique, not a separate attack incident.

### 4.3 Potential Impact

- Hiding the real source of malicious traffic.
- Bypassing weak IP-based access controls.
- Supporting reflection and amplification DDoS attacks.
- Impersonating trusted network devices.
- Making incident investigation and traffic tracing more difficult.

### 4.4 Mitigation Strategies

1. **Ingress and Egress Filtering:** Configure routers and firewalls to reject packets with source IP addresses that are not valid for the network from which they originate.

2. **Implement BCP 38:** Apply network ingress filtering based on Best Current Practice 38 recommendations to reduce the transmission of packets with forged source addresses.

3. **Use Strong Authentication:** Do not rely only on source IP addresses for authentication. Use secure authentication mechanisms and encrypted protocols.

---

## 5. DNS Poisoning and DNS Spoofing

### 5.1 How the Attack Works

The Domain Name System (DNS) translates human-readable domain names into IP addresses, allowing users to access websites and online services.

DNS Poisoning, also known as DNS Cache Poisoning, occurs when an attacker injects false DNS information into a DNS resolver's cache.

As a result, users may be redirected to malicious websites instead of legitimate destinations.

DNS Spoofing is a broader term that can include providing forged DNS responses or manipulating DNS information to redirect network traffic.

Attackers may also compromise DNS management accounts and modify legitimate DNS records, such as A, MX, and NS records.

### 5.2 Real-World Example: DNS Infrastructure Tampering Campaign (2018–2019)

In late 2018, cybersecurity organizations identified increased malicious activity targeting DNS infrastructure.

According to the Cybersecurity and Infrastructure Security Agency (CISA), attackers compromised accounts that could modify DNS records.

They changed records such as Address (A), Mail Exchanger (MX), and Name Server (NS) records to redirect legitimate web and email traffic through attacker-controlled infrastructure.

This activity created opportunities to intercept or manipulate communications.

CISA issued guidance recommending that organizations review DNS records, secure DNS accounts, enable Multi-Factor Authentication, and monitor certificate transparency logs.

### 5.3 Potential Impact

- Redirecting users to malicious websites.
- Theft of login credentials and sensitive information.
- Email interception and manipulation.
- Distribution of malware.
- Loss of trust in legitimate online services.

### 5.4 Mitigation Strategies

1. **Implement DNSSEC:** Use Domain Name System Security Extensions to provide cryptographic authentication and integrity for DNS data and help prevent forged DNS responses.

2. **Secure DNS Management Accounts:** Enable Multi-Factor Authentication (MFA), use strong passwords, and restrict access to DNS management accounts.

3. **Monitor DNS Records:** Regularly review DNS configurations, monitor unexpected record changes, and use Certificate Transparency monitoring to identify suspicious certificates associated with organizational domains.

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

1. **GitHub (2018).** February 28th DDoS Incident Report.  
   https://blog.github.com/news-insights/company-news/ddos-incident-report/

2. **Google Security Blog (2011).** An Update on Attempted Man-in-the-Middle Attacks.  
   https://security.googleblog.com/2011/08/update-on-attempted-man-in-middle.html

3. **MITRE ATT&CK.** Adversary-in-the-Middle (T1557).  
   https://attack.mitre.org/techniques/T1557/

4. **Cybersecurity and Infrastructure Security Agency (CISA).** Mitigate DNS Infrastructure Tampering.  
   https://www.cisa.gov/sites/default/files/publications/CISAInsights-Cyber-MitigateDNSInfrastructureTampering_S508C.pdf

5. **National Institute of Standards and Technology (NIST, 2026).** Secure Domain Name System (DNS) Deployment Guide, Special Publication 800-81 Revision 3.  
   https://csrc.nist.gov/pubs/sp/800/81/r3/final

6. **NIST.** Digital Identity Guidelines and Cybersecurity Publications.  
   https://www.nist.gov/cybersecurity

7. **MITRE ATT&CK.** Enterprise ATT&CK Knowledge Base.  
   https://attack.mitre.org/
