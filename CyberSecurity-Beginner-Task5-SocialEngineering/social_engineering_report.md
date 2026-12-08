# Social Engineering Attacks
### Research Report | Cyber Security Internship

## 1. Introduction

Social Engineering is a cybersecurity attack technique that manipulates people into revealing confidential information, performing unsafe actions, or providing unauthorized access to systems. Instead of relying only on technical vulnerabilities, attackers exploit human psychology, trust, fear, urgency, and curiosity. Social engineering is considered one of the most effective attack vectors because even organizations with strong technical security can be compromised through human mistakes. According to the Verizon 2025 Data Breach Investigations Report, approximately 60% of analyzed breaches involved a human element. This highlights the importance of employee awareness and security training in preventing cyberattacks.

---

## 2. Phishing Attacks

### 2.1 Definition and How Phishing Works

Phishing is a social engineering technique in which attackers impersonate trusted organizations or individuals to trick victims into revealing sensitive information, clicking malicious links, downloading harmful attachments, or entering credentials on fake websites.

Attackers commonly use email, text messages, phone calls, and social media to reach their victims.

### 2.2 Types of Phishing

- **Spear Phishing:** A targeted phishing attack directed at a specific individual or organization. Messages are customized using information about the victim to appear more convincing.

- **Whaling:** A form of spear phishing that specifically targets senior executives or other high-profile individuals, such as CEOs and financial directors.

- **Vishing:** Voice phishing, where attackers use phone calls to impersonate trusted people or organizations and obtain confidential information.

- **Smishing:** SMS phishing, where attackers send fraudulent text messages containing malicious links or requests for sensitive information.

### 2.3 Real-World Case Study: RSA SecurID Attack (2011)

In March 2011, security company RSA disclosed that it had experienced a cyberattack involving targeted phishing emails.

The attackers sent employees emails with the subject line "2011 Recruitment Plan." One employee opened an attached spreadsheet containing malicious content, which allowed attackers to install malware and gain access to RSA's network.

The attackers then moved through the network and stole sensitive information related to RSA's SecurID authentication technology.

This incident demonstrated how a carefully designed phishing email can become the starting point of a much larger security breach.

### 2.4 Potential Impact

- Theft of usernames and passwords.
- Financial fraud and unauthorized transactions.
- Malware and ransomware infections.
- Unauthorized access to organizational networks.
- Exposure of confidential business and customer information.

### 2.5 Prevention Recommendations

1. **Employee Awareness Training:** Train employees to recognize suspicious emails, unexpected attachments, and unusual requests for sensitive information.

2. **Multi-Factor Authentication (MFA):** Require strong MFA, preferably phishing-resistant methods such as passkeys or security keys, to reduce the impact of stolen passwords.

3. **Email Security Controls:** Use spam filters, anti-phishing protection, and email authentication technologies such as SPF, DKIM, and DMARC.

4. **Verify Suspicious Requests:** Avoid clicking unexpected links or opening unknown attachments. Verify unusual requests through a separate trusted communication channel.

---

## 3. Pretexting Attacks

### 3.1 Definition and How It Works

Pretexting is a social engineering technique in which an attacker creates a believable but false scenario to gain the victim's trust and persuade them to reveal information or perform a specific action.

The attacker often impersonates someone with authority or a trusted relationship, such as an IT employee, manager, bank representative, or technical support agent.

A typical pretexting attack may involve:

1. Researching the target and gathering basic personal or organizational information.
2. Creating a believable identity or false situation.
3. Contacting the victim while pretending to have a legitimate reason.
4. Building trust and creating urgency.
5. Asking the victim to disclose information or provide access.

### 3.2 Real-World Case Study: Twitter Social Engineering Attack (2020)

In July 2020, attackers targeted Twitter employees through phone-based social engineering.

The attackers impersonated members of Twitter's IT department and contacted employees about supposed VPN problems.

They directed employees to a fake login website designed to resemble Twitter's legitimate internal login page.

Some employees were persuaded to provide their credentials, allowing the attackers to gain access to internal systems and support tools.

The attackers eventually targeted 130 accounts, tweeted from 45 accounts, and accessed direct messages from 36 accounts.

This incident demonstrates how impersonation and a believable false scenario can be used to manipulate employees and compromise an organization's internal systems.

### 3.3 Potential Impact

- Unauthorized access to internal systems.
- Theft of employee or customer information.
- Compromise of privileged accounts.
- Financial fraud and business disruption.
- Damage to organizational reputation.

### 3.4 Prevention Measures

1. **Identity Verification:** Employees should independently verify the identity of anyone requesting sensitive information or account access, especially IT support personnel.

2. **Strict Access Control:** Apply the principle of least privilege so employees only have access to the systems and information required for their jobs.

3. **Verification Procedures:** Establish clear procedures for password resets, account recovery, and requests involving sensitive information. Never bypass these procedures because of urgency or authority claims.

---

## 4. Baiting Attacks

### 4.1 Definition and How Baiting Works

Baiting is a social engineering technique that uses an attractive offer or item to tempt victims into performing an unsafe action.

Attackers exploit curiosity, greed, or the desire to obtain something valuable.

Baiting can occur in two main forms:

**Physical Baiting:**

Attackers leave infected USB drives or other removable storage devices in places where people may find them. A curious victim may connect the device to a computer, potentially allowing malware to infect the system.

**Digital Baiting:**

Attackers offer free software, movies, games, documents, or other attractive downloads. The files or websites may contain malware or lead victims to fraudulent pages.

### 4.2 Real-World Case Study: Stuxnet and Infected USB Drives (2010)

Stuxnet was a sophisticated computer worm discovered in 2010. It targeted industrial control systems, particularly systems associated with Siemens industrial software.

The malware was capable of spreading through removable storage devices, including infected USB drives.

This was particularly important because some industrial systems were isolated from the internet or connected to restricted networks.

The Stuxnet incident demonstrates the security risks associated with removable media and the possibility of malware entering restricted environments through infected USB devices.

**Note:** Stuxnet is a documented example of USB-based malware propagation. It should not be treated as proof that infected USB drives were deliberately planted as bait in this specific incident.

### 4.3 Potential Impact

- Malware infections across computer systems.
- Unauthorized access to sensitive information.
- Compromise of isolated or restricted networks.
- Data theft and system disruption.
- Damage to industrial and business operations.

### 4.4 Prevention Measures

1. **Control Removable Media:** Restrict the use of unauthorized USB devices and scan approved removable media before use.

2. **Disable Autorun and Autoplay:** Configure systems to prevent automatic execution of programs from removable storage devices.

3. **Use Trusted Download Sources:** Download software only from official and verified websites. Avoid unknown links, suspicious advertisements, and unofficial applications.

---

## 5. Quid Pro Quo Attacks (Bonus)

### 5.1 Definition and How It Works

Quid Pro Quo is a social engineering technique in which an attacker offers a service, benefit, or reward in exchange for information or access.

The attacker may pretend to provide technical support, offer a free service, or promise a reward to convince the victim to cooperate.

For example, an attacker may call an employee while pretending to be an IT support technician and offer to fix a computer problem in exchange for the employee's login credentials.

### 5.2 Potential Impact

- Theft of login credentials.
- Unauthorized access to company systems.
- Installation of malicious software.
- Exposure of confidential information.

### 5.3 Prevention Measures

1. **Verify Service Requests:** Employees should confirm that technical support requests come from authorized personnel through official channels.

2. **Never Share Credentials:** IT staff should never ask employees to reveal their passwords or authentication codes.

3. **Use Official Support Channels:** Employees should report technical problems through approved helpdesk systems instead of accepting unexpected assistance.

---

## 6. Comparison of Social Engineering Attacks

| Attack Type | Primary Target | Psychological Lever Exploited | Best Countermeasure |
|---|---|---|---|
| Phishing | Employees, customers, and account holders | Trust, fear, and urgency | Email security and phishing-resistant MFA |
| Pretexting | Employees, IT staff, and individuals | Authority, trust, and deception | Identity verification procedures |
| Baiting | Employees and computer users | Curiosity, greed, and desire for rewards | USB restrictions and trusted download policies |
| Quid Pro Quo | Employees and technical support users | Desire for assistance or benefits | Verified support procedures and credential protection |

---

## 7. Organizational Recommendations: Employee Security Awareness Checklist

Organizations should implement regular security awareness training to help employees identify and respond to social engineering attacks.

The following five-point checklist can be used:

1. **Recognize Suspicious Messages:** Train employees to identify phishing emails, fake websites, suspicious text messages, and unexpected phone calls.

2. **Verify Identities:** Teach employees to independently verify the identity of people requesting sensitive information or access.

3. **Protect Credentials:** Explain the importance of strong passwords, password managers, and phishing-resistant MFA.

4. **Handle Removable Media Safely:** Train employees not to connect unknown USB devices or download software from untrusted sources.

5. **Report Suspicious Activity:** Establish a clear reporting process so employees can quickly report suspicious emails, calls, links, or security incidents.

Organizations should reinforce these practices through periodic training, realistic phishing simulations, and regular reviews of security procedures.

---

## 8. Conclusion

Social engineering attacks demonstrate that cybersecurity is not only a technical challenge but also a human one. Attackers exploit trust, curiosity, fear, and authority to manipulate people into making decisions that compromise security.

Network administrators and cybersecurity professionals should focus on three key principles:

1. **Educate Employees:** Continuous awareness training helps employees recognize manipulation techniques and suspicious communication.

2. **Verify Before Trusting:** Always verify identities and unusual requests through trusted communication channels before sharing information or granting access.

3. **Combine Human and Technical Controls:** Use MFA, email security, access restrictions, endpoint protection, and clear reporting procedures to reduce the impact of social engineering attacks.

A strong security culture, supported by effective technical controls, is essential for protecting organizations against social engineering threats.

---

## 9. References

1. **Verizon (2025).** 2025 Data Breach Investigations Report.  
   https://www.verizon.com/business/resources/reports/2025-dbir-data-breach-investigations-report.pdf

2. **Cybersecurity and Infrastructure Security Agency (CISA).** Phishing Guidance and Prevention.  
   https://www.cisa.gov/topics/cyber-threats-and-advisories/phishing

3. **Federal Bureau of Investigation (FBI), IC3 (2024).** Cyber Criminals Target Victims Using Social Engineering Techniques.  
   https://www.ic3.gov/PSA/2024/PSA240411

4. **New York State Department of Financial Services (2020).** Twitter Investigation Report.  
   https://www.dfs.ny.gov/reports-and-publications/other-reports/Twitter_Report

5. **Twitter (2020).** An Update on Our Security Incident.  
   https://blog.x.com/en/company/an-update-on-our-security-incident

6. **U.S. Army Cyber Command (2018).** Cybersecurity Fact Sheet: Baiting.  
   https://www.arcyber.army.mil/Resources/Fact-Sheets/Article/1440670/cybersecurity-fact-sheet-baiting/

7. **Industrial Control Systems Cyber Emergency Response Team (ICS-CERT).** Primary Stuxnet Indicators, Advisory ICSA-10-272-01.  
   https://www.fbiic.gov/public/2010/sep/ICSA__Primary_Stuxnet_Indicators.pdf
