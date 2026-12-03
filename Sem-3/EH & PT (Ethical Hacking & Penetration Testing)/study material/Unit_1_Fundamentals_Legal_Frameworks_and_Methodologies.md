# 📘 Unit I: Ethical Hacking Fundamentals, Legal Frameworks & Penetration Testing Methodologies

> [!NOTE]
> **Unit I Syllabus Snapshot — L J Institute of Computer Applications (MCA Sem III)**
> - **Exam Weightage:** `20%` | **Teaching Hours:** `6 Hours` | **Target Equivalent:** ~30 Formatted Pages
> - **Course Objective Covered:** **CO1** — *Explain hacker types, legal frameworks (IT Act, Rules of Engagement), the 5 phases of ethical hacking, the Cyber Kill Chain, and Red/Blue/Purple Team roles.*
> - **Navigation:** [⬅️ Course Overview & Practicals](./00_Course_Overview_Practicals_and_Capstone.md) | [Unit II ➡️](./Unit_2_Reconnaissance_Scanning_Enumeration_and_Vulnerability_Assessment.md)

---

## 📑 Table of Contents

1. [🧠 What Is Hacking?](#-1-what-is-hacking)
2. [🎭 Types of Hackers](#-2-types-of-hackers)
3. [⚖️ Ethical Hacking vs. Malicious Hacking](#️-3-ethical-hacking-vs-malicious-hacking)
4. [🛡️ How Ethical Hacking Strengthens Security & Why Companies Pay for Pentests](#️-4-how-ethical-hacking-strengthens-security--why-companies-pay-for-pentests)
5. [📜 Legal Framework: Information Technology Act, 2000 (India)](#-5-legal-framework-information-technology-act-2000-india)
6. [📝 Written Authorization, Rules of Engagement (RoE), NDAs & Scope Definition](#-6-written-authorization-rules-of-engagement-roe-ndas--scope-definition)
7. [🔄 The 5 Phases of Ethical Hacking (With Real-World Examples)](#-7-the-5-phases-of-ethical-hacking-with-real-world-examples)
8. [⛓️ The Cyber Kill Chain, Attacker Mindset & Defender Interruption](#️-8-the-cyber-kill-chain-attacker-mindset--defender-interruption)
9. [🔴🔵🟣 Red Team vs. Blue Team vs. Purple Team](#-9-red-team-vs-blue-team-vs-purple-team)
10. [🔍 VAPT vs. Penetration Test vs. Vulnerability Assessment](#-10-vapt-vs-penetration-test-vs-vulnerability-assessment)
11. [📐 Standards Overview: PTES & OWASP Testing Guide v4.2](#-11-standards-overview-ptes--owasp-testing-guide-v42)
12. [💻 Virtual Lab Setup Overview (Kali Linux, Metasploitable 2, DVWA)](#-12-virtual-lab-setup-overview-kali-linux-metasploitable-2-dvwa)
13. [📝 Exam Question Bank & Quick Revision Checklist](#-13-exam-question-bank--quick-revision-checklist)

---

## 🧠 1. What Is Hacking?

### 1.1 Core Definition & Origin
**Hacking** is the act of exploring, analyzing, modifying, or exploiting a computer system, network, application, or digital device in order to understand its inner workings or make it behave in ways not originally intended by its designers.

Historically, in the 1950s–1970s (such as at MIT's Tech Model Railroad Club and early computer labs), a *"hack"* meant a clever, unconventional technical solution or creative shortcut. In modern cybersecurity, however, **hacking** specifically refers to **identifying and exploiting weaknesses (vulnerabilities)** in digital systems, software, networks, or human processes to gain unauthorized access, extract data, disrupt operations, or test defensive resilience.

```mermaid
flowchart LR
    A["🔍 Weakness / Vulnerability\n(Bug, Misconfiguration, Weak Password)"] --> B["⚡ Exploit\n(Technique or Payload)"]
    B --> C["🎯 Target Asset\n(Server, Web App, Database, User)"]
    C --> D{"Authorization & Intent?"}
    D -- "✅ Written Permission + Defensive Goal" --> E["🛡️ Ethical Hacking\n(Identify & Fix Before Attackers)"]
    D -- "❌ No Permission + Malicious/Personal Goal" --> F["☠️ Malicious Hacking\n(Theft, Sabotage, Extortion)"]
```

### 1.2 Key Building Blocks of Any Hacking Activity
To understand hacking technically, four core terms must be clearly distinguished:

| Term | Technical Meaning | Example in This Course |
| :--- | :--- | :--- |
| **Asset** | Any valuable system, data, or service an organization wants to protect | A web server hosting customer records or an internal Linux server |
| **Vulnerability** | A flaw in design, implementation, configuration, or operation that weakens security | Unescaped SQL input in DVWA; `sudo vim` misconfiguration; `vsftpd 2.3.4` backdoor |
| **Threat** | Any potential agent or circumstance capable of exploiting a vulnerability | A Black Hat hacker, insider, or automated worm scanning port 21/80 |
| **Exploit** | A piece of code, command sequence, or technique that takes advantage of a vulnerability | Entering `' UNION SELECT user, password FROM users#` or running a Metasploit module |
| **Risk** | The likelihood that a threat exploits a vulnerability combined with its business impact | High risk if an internet-facing database has an unpatched, easily exploitable SQLi flaw |

> [!IMPORTANT]
> **Exam Key Takeaway:** Hacking itself is a **technical skill set**, not inherently good or evil. **Intent + Written Authorization** determine whether hacking is **ethical (legal)** or **malicious (criminal)**.

### 1.3 Why Vulnerabilities Exist in Real Systems
Systems are rarely compromised because of "magic"—vulnerabilities arise from predictable engineering realities:
1. **Software Bugs & Logic Flaws:** Missing input validation (SQL Injection, XSS), broken authorization checks (IDOR), and memory safety errors.
2. **Insecure Default Configurations:** Leaving default passwords (`admin:admin`, `msfadmin:msfadmin`), enabling directory listing, or leaving unnecessary ports open (Telnet, FTP, SMBv1).
3. **Unpatched Systems & Third-Party Libraries:** Failing to apply vendor patches for known CVEs in operating systems, web frameworks, or plugins.
4. **Human Factor:** Weak or reused passwords, falling for spear-phishing emails derived from OSINT, or granting excessive privileges (`sudo -l` misconfigurations).
5. **Supply Chain & Legacy Dependencies:** Maliciously modified third-party packages (e.g., `vsftpd 2.3.4` backdoor) or legacy protocols kept alive for compatibility.

---

## 🎭 2. Types of Hackers

Threat actors and security practitioners are classified by **motivation, skill level, authorization, and organizational backing**.

```mermaid
flowchart TD
    H["🎭 Types of Hackers"]
    H --> WH["🟢 White Hat\nAuthorized Defenders"]
    H --> BH["🔴 Black Hat\nCriminal Attackers"]
    H --> GH["⚪ Grey Hat\nUnauthorized Good-Intent / Mixed"]
    H --> HK["🟣 Hacktivists\nIdeological / Political"]
    H --> SK["🟡 Script Kiddies\nLow-Skill Tool Runners"]
    H --> NS["🔵 Nation-State Actors\nAPT / Cyber Warfare"]
```

### 2.1 Detailed Profile of Each Hacker Category

#### 1. 🟢 White Hat Hackers (Ethical Hackers)
- **Who they are:** Certified security professionals, penetration testers, red teamers, and security researchers hired or explicitly authorized by an organization.
- **Motivation:** Strengthen defenses, uncover vulnerabilities before criminals do, ensure regulatory compliance, and protect customer data.
- **Authorization:** **Always operates under a signed written contract, NDA, and Rules of Engagement (RoE).**
- **Outcome:** Delivers a structured VAPT report with Proof-of-Concept (PoC) evidence and remediation advice.

#### 2. 🔴 Black Hat Hackers (Crackers / Malicious Attackers)
- **Who they are:** Cybercriminals who break into systems illegally without permission.
- **Motivation:** Direct financial gain (ransomware, banking fraud, selling stolen credentials on dark-web markets), corporate espionage, or personal malice.
- **Authorization:** **Zero authorization.** Violates cybercrime laws such as India's IT Act 2000.
- **Outcome:** Data breaches, financial theft, service downtime, extortion, and persistent hidden backdoors.

#### 3. ⚪ Grey Hat Hackers
- **Who they are:** Skilled individuals who operate in a legal and ethical grey zone—often scanning or probing systems **without prior permission**, yet without intent to steal or destroy.
- **Motivation:** Curiosity, ego/reputation, or wanting to alert a company to a flaw (sometimes hoping for a reward or "consulting fee").
- **Authorization:** **Unauthorized.** Even if they notify the vendor afterward ("Look, your database was open, please fix it"), probing without permission is still illegal in most jurisdictions (including India) and can look identical to a Black Hat attack in SOC logs.
- **Distinction from Bug Bounty Hunters:** Registered **Bug Bounty** hunters (on HackerOne/Bugcrowd) are **White Hats**, because the company's public bug bounty policy grants explicit scoped authorization.

#### 4. 🟣 Hacktivists
- **Who they are:** Ideologically, socially, or politically motivated hackers (individuals or collectives).
- **Motivation:** Protest government policies, corporate practices, censorship, or social injustices; raise public awareness for a cause.
- **Common Tactics:** Website defacement, Distributed Denial-of-Service (DDoS) attacks, leaking internal emails/documents ("doxing" organizations).
- **Authorization:** **Unauthorized** and illegal despite political or moral framing.

#### 5. 🟡 Script Kiddies
- **Who they are:** Inexperienced beginners with little understanding of underlying networking, OS internals, or exploit code.
- **Motivation:** Thrill-seeking, bragging rights among peers, curiosity, or minor disruption.
- **Common Tactics:** Downloading pre-built exploits, automated scanners, or YouTube/GitHub tools (e.g., running SQLmap, Metasploit autopwn scripts, or LOIC) blindly against random targets without knowing how the payload works—or accidentally damaging systems or infecting themselves with trojanized hacking tools.

#### 6. 🔵 Nation-State Actors (Advanced Persistent Threats — APTs)
- **Who they are:** State-sponsored intelligence units, military cyber commands, or elite government-funded hacking groups.
- **Motivation:** Geopolitical advantage, military/defense espionage, intellectual property theft, sabotage of critical national infrastructure (power grids, telecom, banking, healthcare, nuclear/industrial systems).
- **Characteristics:** Virtually unlimited funding, patience (staying undetected inside networks for months or years), custom zero-day exploits, supply-chain compromises, and spear-phishing campaigns.

### 2.2 Master Comparison Table: Hacker Types

| Hacker Type | Authorization | Technical Skill | Primary Motivation | Typical Tactics | Legal Status |
| :--- | :---: | :---: | :--- | :--- | :--- |
| **White Hat** | ✅ Written & Scoped | High | Defense, risk reduction, compliance | Controlled VAPT, Red Teaming, Responsible Disclosure | **Legal** |
| **Black Hat** | ❌ None | Medium–High | Financial gain, theft, extortion | Ransomware, SQLi, phishing, zero-days, backdoors | **Illegal** |
| **Grey Hat** | ❌ None | Medium–High | Curiosity, recognition, unsolicited disclosure | Unsolicited scanning/probing, reporting flaws after access | **Illegal** (Unauthorized) |
| **Hacktivist** | ❌ None | Low–High | Political, social, or ideological protest | Defacement, DDoS, data leaks | **Illegal** |
| **Script Kiddie** | ❌ None | Low | Thrill, status, curiosity | Pre-made scripts, automated scanners, blindly copied payloads | **Illegal** |
| **Nation-State (APT)** | ❌ Target Unauthorized (State-backed) | Very High | Espionage, sabotage, geopolitical power | Custom malware, zero-days, supply-chain attacks, living-off-the-land | **Cyber Warfare / Illegal under target law** |

---

## ⚖️ 3. Ethical Hacking vs. Malicious Hacking

Although both an **ethical hacker** and a **malicious hacker** may use the *exact same tools* (Nmap, Metasploit, Burp Suite, Hydra, John the Ripper) and follow similar technical stages, their engagement boundaries, rules, and outcomes are polar opposites.

| Dimension | 🛡️ Ethical Hacking | ☠️ Malicious Hacking |
| :--- | :--- | :--- |
| **Authorization** | Explicit **signed written contract**, NDA, and Rules of Engagement | **No permission** whatsoever |
| **Scope Boundary** | Strictly restricted to approved IPs, domains, URLs, and time windows | Opportunistic; targets anything reachable, including third parties and backups |
| **Primary Goal** | Find and **prove** security gaps so the owner can fix them | Exploit gaps for **profit, espionage, sabotage, or extortion** |
| **Handling of Sensitive Data** | Minimal proof only (e.g., DB version, first few masked rows); **zero exfiltration**; data destroyed post-engagement | Mass exfiltration, sale on dark web, encryption for ransom |
| **Destructive Actions** | Avoids DoS, data deletion, or irreversible system changes unless explicitly approved | Frequently causes downtime, corruption, log destruction, or ransomware lockouts |
| **Post-Access Action** | Documents reproduction steps and cleans up test artifacts (shells, test accounts) | Installs persistent backdoors/rootkits to maintain covert long-term access |
| **Deliverable** | Formal **VAPT Report** (Executive Summary + CVSS + PoC + Remediation) | Ransom note, stolen data dump, or silent ongoing espionage |
| **Accountability** | Full identity transparency, legal liability under contract/NDA | Anonymity via VPNs, Tor, compromised proxies |

> [!TIP]
> **Exam Framing Tip:** If asked *"How can two people run the exact same Nmap and Metasploit commands, yet one is a criminal and the other is a paid professional?"* — structure your answer around **Written Authorization**, **Defined Scope & RoE**, **Data Handling / Non-Destructive Limits**, and **Remediation Reporting**.

---

## 🛡️ 4. How Ethical Hacking Strengthens Security & Why Companies Pay for Pentests

### 4.1 How Ethical Hacking Strengthens Security
1. **Proactive Discovery (Shift Left / Before Breach):** Finds exploitable flaws *before* real threat actors weaponize them.
2. **Validates Real-World Defense Effectiveness:** Tests whether firewalls, WAFs, IDS/IPS, SIEM alerts, and SOC teams actually detect and stop an active human attacker—not just whether a security tool is "turned on."
3. **Uncovers Chained & Business-Logic Risks:** Automated scanners check one bug at a time; ethical hackers chain multiple "Medium" issues (e.g., information disclosure + weak password reset + IDOR) into a "Critical" full-account takeover.
4. **Tests Incident Response Readiness:** When ethical hackers simulate attacks, Blue Teams practice log correlation, alert triage, and containment under realistic pressure.
5. **Builds Security Culture & Developer Awareness:** Concrete Proof-of-Concept demonstrations (showing a live SQLi dump or XSS session hijack) motivate engineering teams far more effectively than abstract policy checklists.

### 4.2 Why Companies Pay for Penetration Tests
Organizations spend significant budgets on regular penetration testing for **five concrete business drivers**:

```mermaid
flowchart LR
    P["💼 Why Companies Pay for Pentests"]
    P --> C1["💰 Prevent Massive Breach Costs\n(Ransomware, Downtime, Incident Response)"]
    P --> C2["⚖️ Regulatory & Compliance Mandates\n(PCI-DSS, ISO 27001, RBI, HIPAA, GDPR)"]
    P --> C3["🤝 Customer & Enterprise Trust\n(Vendor Security Audits & B2B Contracts)"]
    P --> C4["🚀 Major Architecture / App Changes\n(New Cloud Migration, API, or Release)"]
    P --> C5["🛡️ Cyber Insurance Requirements\n(Lower Premiums & Policy Eligibility)"]
```

1. **Financial Protection (ROI):** A single penetration test costs a tiny fraction of what a data breach costs (forensics, legal penalties, regulatory fines, customer churn, ransomware payments, and reputational collapse).
2. **Compliance & Legal Mandates:** Standards and regulators (such as **PCI-DSS** for payment cards, **ISO 27001**, **RBI cybersecurity frameworks** in India, **HIPAA**, and **GDPR**) mandate periodic vulnerability assessments and penetration tests.
3. **Enterprise Customer & Partner Assurance:** B2B clients routinely demand an independent **VAPT Attestation / Executive Summary** before signing contracts or integrating APIs.
4. **Post-Deployment & Change Validation:** Whenever a company launches a new web application, migrates to cloud infrastructure, or updates authentication logic, pentesting ensures no regressions opened a backdoor.
5. **Cyber Insurance Eligibility:** Insurers increasingly require documented annual pentests and proof that Critical/High findings are remediated before underwriting coverage.

---

## 📜 5. Legal Framework: Information Technology Act, 2000 (India)

In India, computer crimes, unauthorized access, and cyber offenses are governed primarily by the **Information Technology Act, 2000** (as amended by the **IT Amendment Act, 2008**). Every ethical hacker operating in India must know these exact statutory provisions so they understand both what criminals are prosecuted under and what **unauthorized testing** triggers.

> [!CAUTION]
> **Golden Legal Rule:** Good intentions ("I was just testing security to help them") are **NOT** a legal defense under the IT Act 2000. Without **explicit permission from the owner or person in charge** of the computer system, even running an intrusive scan or accessing a single unauthorized file can violate Section 43 / Section 66.

### 5.1 Syllabus-Mandated IT Act 2000 Sections

| Section | Statutory Title / Focus | Core Offense Covered | Key Penalties / Legal Consequence | Ethical Hacking Relevance |
| :---: | :--- | :--- | :--- | :--- |
| **Section 43** | **Penalty and Compensation for Damage to Computer, Computer System, etc.** | Unauthorized access, downloading/copying data, introducing viruses/contaminants, causing damage/disruption/DoS, or assisting unauthorized access **without permission of the owner** | **Civil liability** — offender is liable to pay **damages by way of compensation** to the affected person | Even non-malicious unauthorized scanning, copying `/etc/passwd`, or crashing a server during an unauthorized test triggers Section 43 |
| **Section 65** | **Tampering with Computer Source Documents** | Knowingly or intentionally concealing, destroying, or altering (or causing another to do so) any **computer source code** required by law to be kept/maintained | **Criminal offense** — imprisonment up to **3 years**, or fine up to **₹2,00,000**, or both | Modifying source code, injecting web shells/backdoors into application code, or tampering with protected source files without authorization |
| **Section 66B** | **Punishment for Dishonestly Receiving Stolen Computer Resource or Communication Device** | Dishonestly receiving or retaining any stolen computer resource or communication device knowing (or having reason to believe) it is stolen | Imprisonment up to **3 years**, or fine up to **₹1,00,000**, or both | Buying, holding, or trading leaked corporate databases, stolen credentials, or compromised hardware |
| **Section 66C** | **Punishment for Identity Theft** | Fraudulently or dishonestly making use of the electronic signature, **password**, or any other unique identification feature of any other person | Imprisonment up to **3 years**, and fine up to **₹1,00,000** | Using cracked/stolen user passwords, hijacked session cookies (XSS), or spoofed credentials outside an authorized pentest |
| **Section 66F** | **Punishment for Cyber Terrorism** | Acts committed with intent to threaten the **unity, integrity, security, or sovereignty of India** or strike terror in the people by denying access to authorized users, penetrating/accessing a computer resource without authorization, or introducing contaminants causing death/injury/damage to critical infrastructure (or accessing restricted sensitive info affecting national security) | Imprisonment which may **extend to imprisonment for life** | Strictly distinguishes ordinary cybercrime from attacks on critical national infrastructure, government systems, and national security assets |

### 5.2 Deep-Dive Notes on Each Section

#### 🔹 Section 43 — Civil Liability for Unauthorized Acts
Section 43 lists specific unauthorized acts (clauses `(a)` through `(j)`) when performed **without permission of the owner or person in charge** of a computer, computer system, or computer network:
- `(a)` Accessing or securing access to such computer/system/network.
- `(b)` Downloading, copying, or extracting any data, computer database, or information.
- `(c)` Introducing or causing to be introduced any computer contaminant or computer virus.
- `(d)` Damaging or causing damage to any computer, system, data, or programs.
- `(e)` Disrupting or causing disruption of any computer or network (e.g., Denial of Service).
- `(f)` Denying or causing the denial of access to any person authorized to access it.
- `(g)` Providing any assistance to any person to facilitate access in contravention of the Act.
- `(h)` Charging the services availed by a person to the account of another person by tampering/manipulating.
- `(i)` Destroying, deleting, or altering information or diminishing its value/utility.
- `(j)` Stealing, concealing, destroying, or altering any computer source code used for a computer resource with an intention to cause damage.

> [!NOTE]
> **Relation Between Section 43 and Section 66:** Under the IT (Amendment) Act, 2008, if *any* act referred to in **Section 43** is committed **"dishonestly or fraudulently"**, it escalates from civil compensation under Section 43 to a **criminal offense under Section 66** (punishable with up to 3 years imprisonment, or ₹5 lakh fine, or both).

#### 🔹 Section 65 — Tampering with Computer Source Documents
- Applies when someone knowingly or intentionally conceals, destroys, or alters **computer source code** (programs, commands, design/layout, and program analysis) when the source code is required to be kept or maintained by law for the time being in force.
- **Penalty:** Imprisonment up to **3 years**, or fine up to **₹2,00,000**, or both.

#### 🔹 Section 66B — Dishonestly Receiving Stolen Computer Resource
- Targets the downstream handling/possession side of cybercrime: knowingly receiving or retaining stolen devices, stolen digital assets, or stolen data resources dishonestly.
- **Penalty:** Imprisonment up to **3 years**, or fine up to **₹1,00,000**, or both.

#### 🔹 Section 66C — Identity Theft
- Directly covers unauthorized use of **electronic signatures, passwords, or unique identification features** (such as user tokens, OTPs, biometric identifiers, or employee login credentials) belonging to another person fraudulently or dishonestly.
- **Penalty:** Imprisonment up to **3 years**, and fine up to **₹1,00,000**.

#### 🔹 Section 66F — Cyber Terrorism
- The most severe cybersecurity provision in the IT Act 2000. Covers two major limbs:
  1. **Clause (1)(A):** With intent to threaten India's unity, integrity, security, or sovereignty, or strike terror: denying access (`(i)`), attempting to penetrate/access without authorization (`(ii)`), or introducing contaminants (`(iii)`) likely to cause death, injuries, destruction of property, disruption of essential supplies/services, or adversely affect **Critical Information Infrastructure** (Section 70).
  2. **Clause (1)(B):** Knowingly/intentionally penetrating or accessing a computer resource without authorization (or exceeding authorized access) to obtain restricted information/data/databases related to national security, defense, foreign relations, etc.
- **Penalty:** Imprisonment up to **imprisonment for life**.

---

## 📝 6. Written Authorization, Rules of Engagement (RoE), NDAs & Scope Definition

Before a single Nmap packet leaves Kali Linux in a real engagement, four foundational governance controls must be locked down in writing.

```mermaid
flowchart LR
    A["1️⃣ NDA Signed\n(Protects Confidentiality)"] --> B["2️⃣ Scope Defined\n(What IS & IS NOT Tested)"]
    B --> C["3️⃣ Rules of Engagement (RoE)\n(How, When & Emergency Contacts)"]
    C --> D["4️⃣ Written Authorization ('Get Out of Jail Free' Letter)\n(Signed by Executive Owner)"]
    D --> E["🚀 Authorized Testing Begins"]
```

### 6.1 Concept of Written Authorization ("Permission to Hack" Letter)
- **What it is:** A formal, legally binding authorization document signed by an authorized executive of the client organization (e.g., CISO, CTO, CEO, or legal owner of the target infrastructure) explicitly granting the testing team permission to conduct security testing against specified assets.
- **Why it is non-negotiable:**
  1. Provides the legal defense proving testing was **authorized** (preventing prosecution under Section 43/66 of the IT Act 2000 or similar laws).
  2. Confirms that third parties (such as cloud providers, ISPs, or hosting vendors) are notified where applicable.
  3. Protects the individual tester if a SOC team detects the scan and escalates to law enforcement—the tester presents the signed authorization letter immediately.

### 6.2 Rules of Engagement (RoE)
The **Rules of Engagement (RoE)** document defines *how* the penetration test will be conducted operationally so that testing remains safe, predictable, and controlled.

| RoE Component | What It Specifies | Concrete Example |
| :--- | :--- | :--- |
| **Testing Windows** | Exact dates and daily hours when active testing is permitted | Mon–Fri, `22:00 – 05:00 IST` (off-peak hours) to avoid production slowdowns |
| **Allowed & Forbidden Techniques** | Which attack classes are permitted vs. strictly banned | SQLi & XSS allowed; **DoS/DDoS, phishing employees, and destructive exploits forbidden** |
| **Source IP Disclosure** | Attacker IP addresses so the client can distinguish the tester from real attackers (or monitor Blue Team detection) | Kali/Cloud jump-box static IP `203.0.113.45` |
| **Escalation & Emergency Stop ("Stop Testing")** | 24×7 emergency contacts if a server crashes or a real active breach is discovered mid-test | Client CISO phone + Tester Lead phone; immediate halt protocol |
| **Data Handling & Evidence Rules** | How screenshots/dumps are stored, encrypted, and purged after reporting | Store in encrypted volume; capture only DB version & masked sample; delete after 30 days |
| **Testing Type** | Black-box, Grey-box, or White-box | Grey-box with two standard test user accounts (`user_a`, `user_b`) for IDOR testing |

### 6.3 Non-Disclosure Agreements (NDAs)
- **What an NDA is:** A binding confidentiality contract executed between the client and the penetration testing firm/individual *before* any sensitive architectural details, credentials, or findings are shared.
- **What it protects:**
  - **Before/During Testing:** Network diagrams, internal IP ranges, source code, test credentials, and business workflows shared by the client.
  - **After Testing:** The **discovered vulnerabilities**, PoC screenshots, extracted sample records, and the final VAPT report itself—because a VAPT report is effectively a blueprint for attacking the company if leaked.
- **Mutual vs. Unilateral NDA:** Often mutual (protecting client data and the tester's proprietary methodologies/tools).

### 6.4 Scope Definition (In-Scope vs. Out-of-Scope)
**Scope creep** (accidentally testing an IP or third-party vendor outside approved boundaries) is one of the fastest ways for an ethical hacker to break the law.

| Category | In-Scope (Authorized) | Out-of-Scope (Strictly Forbidden) |
| :--- | :--- | :--- |
| **IP Addresses / Subnets** | `192.168.56.102`, `203.0.113.10/29` | Production payment gateway `203.0.113.50`, neighboring ISP IPs |
| **Domains / Web Apps** | `https://app-staging.client.com/*` | `https://hr-payroll.client.com`, third-party SaaS (`salesforce.com`, `aws.amazon.com` console) |
| **Attack Vectors** | OWASP Top 10 web testing, authenticated IDOR | Physical break-ins, social engineering/phishing, volumetric DoS |
| **Third-Party Cloud / SaaS** | Client-owned EC2 application layer (with AWS notice if required) | Underlying AWS/Azure hypervisor or shared SaaS infrastructure |

> [!WARNING]
> **Critical Scope Rule:** Always verify DNS resolutions before scanning! If `dev.client.com` resolves to a third-party SaaS IP (like Cloudflare or a shared CDN/hosting provider) that is **not** owned by the client, scanning that IP without verification can violate scope.

### 6.5 What Happens When You Test Without Permission?
Testing any system—even out of curiosity, academic practice, or "to help fix a bug"—without prior written authorization carries severe consequences:

1. **Criminal Prosecution & Imprisonment:** Under the IT Act 2000 (Sections 43, 66, 65, 66C, 66F), unauthorized access or data extraction can lead to police FIRs, device seizure, arrest, heavy fines, and years in prison.
2. **Civil Lawsuits & Financial Damages:** Companies can sue for incident response costs, forensic investigation fees, system downtime, and reputational harm (Section 43 compensation).
3. **Academic & Career Destruction:** Expulsion from university programs, revocation of professional certifications (CEH, OSCP, Security+ codes of ethics strictly forbid unauthorized testing), and permanent background-check disqualification from cybersecurity jobs.
4. **Accidental Collateral Damage:** Even a "harmless" Nmap `-sV` or Nessus scan can crash fragile legacy IoT/medical/industrial devices or trigger massive alert storms in a company's SOC, costing thousands of dollars in emergency response.
5. **Indistinguishable from a Real Attacker:** Defenders looking at firewall and IDS logs see hostile reconnaissance and exploit payloads—they cannot read your mind to know you are "friendly."

---

## 🔄 7. The 5 Phases of Ethical Hacking (With Real-World Examples)

Every structured ethical hacking engagement follows the classic **5 Phases of Ethical Hacking**. Understanding the objective, tools, outputs, and real-world behavior at each phase is mandatory for **CO1** and **Practical 8**.

```mermaid
flowchart LR
    P1["1️⃣ Reconnaissance\n(Footprinting / OSINT)"] --> P2["2️⃣ Scanning &\nEnumeration"]
    P2 --> P3["3️⃣ Gaining Access\n(Exploitation)"]
    P3 --> P4["4️⃣ Maintaining Access\n(Persistence & Pivoting)"]
    P4 --> P5["5️⃣ Covering Tracks\n(Cleanup / Log Evasion)"]
    P5 -. "Ethical Hacker:\nReport & Remediate" .-> R["📄 VAPT Report"]
```

### 7.1 Phase 1: Reconnaissance (Information Gathering / Footprinting)
- **Core Objective:** Gather as much intelligence as possible about the target organization, infrastructure, domains, employees, and technology stack *before* launching direct attacks.
- **Two Sub-Types:**
  1. **Passive Reconnaissance:** Gathering publicly available information without sending packets directly to the target's servers (virtually undetectable by the target).
  2. **Active Reconnaissance:** Light direct interaction (e.g., querying the target's DNS server, browsing public web pages, or calling a reception desk).
- **Key Techniques & Course Tools:**
  - Google Dorking (`site:`, `filetype:`, `inurl:`, `intitle:`, `cache:`)
  - `WHOIS` domain registration & registrar lookups
  - DNS querying (`dig`, `nslookup` for `A`, `MX`, `NS`, `TXT`, `AXFR`)
  - `theHarvester` (emails & subdomains), `Shodan` (exposed IoT/servers), `Maltego CE`, `Recon-NG`, LinkedIn OSINT
- **Real-World Example:**
  > Before attacking a mid-sized fintech company, an attacker (or authorized pentester) uses **LinkedIn OSINT** to identify that the company runs **AWS + Jenkins**, uses **Google Dorks** (`site:target.com filetype:pdf`) to discover an old employee onboarding PDF exposing the email format (`first.last@target.com`) and VPN portal URL (`vpn.target.com`), and uses **Shodan** to spot an unauthenticated staging server left exposed on the internet. Zero intrusion alarms fire during this phase!

---

### 7.2 Phase 2: Scanning & Enumeration
- **Core Objective:** Transition from passive discovery to **actively probing the target network** to identify live hosts, open TCP/UDP ports, running service versions, operating systems, network shares, and known vulnerabilities.
- **Scanning vs. Enumeration Distinction:**
  - **Scanning:** Broad technical probing to find *what is alive and listening* (hosts, ports, OS, CVEs).
  - **Enumeration:** Extracting *specific, actionable internal details* through active connections—such as valid usernames, SMB shares, SNMP MIB trees, banner strings, and web directories.
- **Key Techniques & Course Tools:**
  - **Port & OS Scanning:** `nmap` (`-sS`, `-sT`, `-sU`, `-sV`, `-O`, `-A`, `--script=vuln`)
  - **Banner Grabbing:** `nc` (Netcat) connecting to ports `21`, `22`, `25`, `80`
  - **Service Enumeration:** `enum4linux -a` (SMB/NetBIOS shares & users), SNMP walking, SMTP `VRFY`/`EXPN`
  - **Vulnerability Scanning:** **Nessus Essentials** network scan + CVE/CVSS triage on `nvd.nist.gov`
- **Real-World Example:**
  > Using Nmap (`nmap -sS -sV -O 192.168.56.102`), the tester discovers Port `21/tcp` running **`vsftpd 2.3.4`**, Port `80/tcp` running **Apache/PHP hosting `/dvwa`**, and Ports `139/445` running **Samba 3.0.20**. Running `enum4linux -a` reveals local usernames (`msfadmin`, `service`, `user`), while Nessus flags `vsftpd 2.3.4` as **CVSS 10.0 Critical** due to a known backdoor.

---

### 7.3 Phase 3: Gaining Access (Exploitation)
- **Core Objective:** Leverage vulnerabilities discovered in Phase 2 to **breach the target system**, bypass authentication, execute arbitrary code, or extract restricted data, then escalate from a low-privilege account to `root` / `SYSTEM`.
- **Key Attack Paths Covered in This Course:**
  1. **Network/Service Exploitation:** Using **Metasploit Framework** (`exploit/unix/ftp/vsftpd_234_backdoor` or Samba `usermap_script`) to obtain a shell or **Meterpreter** session.
  2. **Privilege Escalation:** Moving from `www-data` or `daemon` to `root` via `sudo -l` misconfigurations, **SUID binaries** (`find / -perm -4000`, **GTFOBins**), or Windows unquoted service paths / `getsystem`.
  3. **Password Attacks:** Cracking `/etc/shadow` or dumped MD5 hashes with **John the Ripper** / **Hashcat**, or online brute-forcing SSH/HTTP login forms with **Hydra**.
  4. **Web Application Exploitation:** Exploiting **DVWA** via **SQL Injection** (dumping `users` table), **XSS** (session cookie theft), **File Upload** (PHP webshell), **CSRF**, and **IDOR** using **Burp Suite**.
- **Real-World Example:**
  > In the 2017 **Equifax breach**, attackers exploited a known unpatched vulnerability in Apache Struts (CVE-2017-5638) on a public web portal (Gaining Access), pivoted to internal databases holding 147 million records, and used weak plaintext credentials found in configuration files to expand access. In our lab, this mirrors exploiting SQLi or uploading a PHP webshell on DVWA to gain `www-data` shell execution and then escalating to `root` via a misconfigured SUID binary.

---

### 7.4 Phase 4: Maintaining Access (Persistence & Post-Exploitation)
- **Core Objective:** Ensure that access survives system reboots, password resets, or patched initial entry points, while gathering deeper intelligence or pivoting to other internal systems.
- **How Malicious Attackers Do It:**
  - Creating hidden backdoor user accounts (e.g., adding a rogue UID `0` user or SSH key in `/root/.ssh/authorized_keys`).
  - Installing **Trojans, rootkits, web shells, scheduled cron jobs**, or Windows Registry `Run` keys.
  - Using **Metasploit `msfvenom`** staged/stageless reverse shells with a persistent `multi/handler` C2 listener, or **Meterpreter `migrate`** to move from a fragile exploited process into a stable system process (`explorer.exe` / `svchost.exe`).
- **How Ethical Hackers Approach Phase 4:**
  - Typically **demonstrated in a controlled, non-destructive way** (or simulated via creating a documented, harmless test user or writing a proof file `/tmp/pentest_proof.txt`), **never** leaving covert malware behind! Any persistence artifact created to prove impact **must be removed during cleanup** and documented in the report.
- **Real-World Example:**
  > During a ransomware intrusion (e.g., corporate network breaches), attackers do not immediately encrypt machines on Day 1. After gaining initial access via a compromised VPN or phishing link, they stay hidden for weeks (**dwell time**), dump LSASS/shadow hashes (`hashdump`), register a rogue admin account, and deploy scheduled tasks so that even if IT patches the VPN, the attacker still retains remote control.

---

### 7.5 Phase 5: Covering Tracks (Cleanup & Evasion)
- **Core Objective:**
  - **For Malicious Hackers:** Erase forensic evidence of compromise so defenders and incident responders do not detect the intrusion or trace it back to the attacker.
  - **For Ethical Hackers:** Safely **restore the system to its pre-test state** (delete uploaded webshells, temporary test users, and payloads) while **preserving** the tester's own audit trail—**never deleting production security logs!**
- **Malicious Evasion Techniques (Understanding the Threat):**
  - Clearing or tampering with Linux logs (`/var/log/auth.log`, `/var/log/syslog`, `~/.bash_history`) or Windows Event Logs (`Security`, `System`, `Application` via `clearev` in Meterpreter).
  - Modifying file timestamps (**timestomping**) to blend backdoors with legitimate OS binaries.
  - Tunneling traffic over encrypted channels (HTTPS/SSH) to evade plaintext IDS signatures.
- **Real-World Example:**
  > After dumping customer tables from a compromised Linux web server, an attacker runs `history -c` and overwrites `/var/log/apache2/access.log` and `/var/log/auth.log` to erase their source IP and SQLi requests. However, well-defended enterprises forward logs in real time to a central **SIEM (like Splunk)**—so wiping local logs immediately triggers a high-priority *"Audit Log Cleared"* alert!

> [!WARNING]
> **Critical Ethical Distinction in Phase 5:** An ethical hacker **NEVER wipes client security logs**! Clearing logs destroys audit trails needed by the Blue Team and violates professional Rules of Engagement. Instead, Phase 5 for a pentester means **Artifact Cleanup** (removing test files, webshells, and temporary accounts) + verifying the Blue Team's logging captured the test properly.

### 7.6 Summary Matrix of the 5 Phases

| Phase | Core Question Answered | Key Tools (This Course) | Attacker Goal | Ethical Hacker Boundary |
| :--- | :--- | :--- | :--- | :--- |
| **1. Reconnaissance** | *Who/what is the target?* | Google Dorks, `whois`, `dig`, `theHarvester`, Shodan, Maltego, Recon-NG | Map attack surface silently | Respect OSINT laws; stay in authorized domain |
| **2. Scanning & Enumeration** | *What ports, services & flaws exist?* | `nmap`, `nc`, `enum4linux`, Nessus Essentials, `nvd.nist.gov` | Find weakest entry point | Throttle scans (`-T3`/`-T4`) to prevent DoS |
| **3. Gaining Access** | *Can I break in & get root?* | Metasploit, MSFvenom, Burp Suite, SQLi, XSS, Hydra, John, Hashcat | Breach system & escalate privilege | Proof-of-concept only; no mass data theft |
| **4. Maintaining Access** | *Can I stay inside across reboots?* | Meterpreter (`migrate`, `hashdump`), SSH keys, webshells | Long-term C2 & lateral movement | Test only if RoE permits; track every artifact |
| **5. Covering Tracks** | *Was I noticed / is cleanup done?* | Log review, artifact removal | Hide forensic footprints | **Never delete client logs**; remove only test artifacts |

---

## ⛓️ 8. The Cyber Kill Chain, Attacker Mindset & Defender Interruption

Developed by **Lockheed Martin**, the **Cyber Kill Chain** models the **7 sequential stages** of a real-world cyber intrusion (especially APT and targeted attacks). The central principle is: **an attack is a chain—if defenders detect and break even ONE link, the entire intrusion fails.**

### 8.1 Mapping the 7 Cyber Kill Chain Stages to the 5 Ethical Hacking Phases

```mermaid
flowchart TD
    subgraph KC["⛓️ Lockheed Martin Cyber Kill Chain (7 Stages)"]
        K1["1. Reconnaissance"] --> K2["2. Weaponization"]
        K2 --> K3["3. Delivery"]
        K3 --> K4["4. Exploitation"]
        K4 --> K5["5. Installation"]
        K5 --> K6["6. Command & Control (C2)"]
        K6 --> K7["7. Actions on Objectives"]
    end

    subgraph EH["🛡️ 5 Phases of Ethical Hacking"]
        E1["Phase 1: Reconnaissance &\nPhase 2: Scanning/Enumeration"]
        E2["Phase 3: Gaining Access"]
        E3["Phase 4: Maintaining Access"]
        E4["Phase 5: Covering Tracks /\nImpact Execution"]
    end

    K1 -.-> E1
    K2 -. "Offline Exploit/Payload Prep\n(e.g., MSFvenom)" .-> E2
    K3 -. "Transmit Payload" .-> E2
    K4 -.-> E2
    K5 -.-> E3
    K6 -.-> E3
    K7 -.-> E4
```

| # | Cyber Kill Chain Stage | What Happens Technically | Mapped Ethical Hacking Phase | Example in This Course |
| :---: | :--- | :--- | :--- | :--- |
| **1** | **Reconnaissance** | Researching target IPs, domains, emails, tech stack, and employees | **Phase 1 (Reconnaissance)** & **Phase 2 (Scanning/Enum)** | `theHarvester`, Google Dorks, `dig`, LinkedIn OSINT, `nmap` |
| **2** | **Weaponization** | Coupling a remote access payload with an exploit into a deliverable file/payload *(happens on attacker's machine)* | Prep step before **Phase 3** | Generating a reverse shell with **`msfvenom`** or crafting a malicious `.php` webshell / XSS payload |
| **3** | **Delivery** | Transmitting the weaponized payload to the target environment | Entry into **Phase 3 (Gaining Access)** | Sending a spear-phishing email, uploading `shell.php` via DVWA File Upload, or sending HTTP SQLi request via Burp |
| **4** | **Exploitation** | Triggering the vulnerability to execute the attacker's code on the target | **Phase 3 (Gaining Access)** | Triggering `vsftpd_234_backdoor`, executing `/uploads/shell.php?cmd=id`, or running `UNION SELECT` |
| **5** | **Installation** | Installing a persistent backdoor, implant, or privilege escalation mechanism | **Phase 4 (Maintaining Access)** | Migrating Meterpreter (`migrate`), exploiting SUID binary for `root`, adding persistence |
| **6** | **Command & Control (C2)** | Establishing a bidirectional channel between compromised host and attacker | **Phase 4 (Maintaining Access)** | Target connects back to Kali's **`exploit/multi/handler`** listener on `LHOST:LPORT` |
| **7** | **Actions on Objectives** | Achieving the attacker's end goal (data theft, ransomware, destruction, lateral movement) | **Phase 4/5** (Exfiltration / Cleanup) | Dumping `/etc/shadow`, `hashdump`, exfiltrating user DB records, or clearing tracks |

### 8.2 How Attackers Think (The Attacker Mindset)
To defend effectively, students must understand **how attackers actually think**—which is fundamentally different from how software developers or IT admins think:

1. **Defenders think in Lists; Attackers think in Graphs:**
   - A developer secures the *happy path* (login form, firewall rule list).
   - An attacker looks for **chained paths** across overlooked components: *"If `/upload` only checks `Content-Type`, I upload a PHP webshell → get `www-data` → check `sudo -l` → abuse `vim` → become `root` → read `/etc/shadow` → crack passwords → log into internal DB!"*
2. **Path of Least Resistance:** Attackers never try to break AES-256 encryption if they can steal the password via LinkedIn OSINT + phishing, SQL injection, or default credentials (`msfadmin:msfadmin`).
3. **Assume Controls Have Gaps:** Attackers immediately test whether a control is **client-side only** (e.g., JavaScript file-type check or HTML `<select>` dropdown in DVWA Medium) and bypass it with Burp Repeater.
4. **Patience & Asymmetry:** A defender has to protect *every* port, *every* input field, and *every* employee 100% of the time. An attacker only needs **one forgotten staging server or one unvalidated parameter** to succeed.
5. **Living Off the Land:** Skilled attackers prefer using legitimate built-in tools already on the victim (`bash`, `find`, `sudo`, `curl`, `PowerShell`) rather than dropping noisy custom malware.

### 8.3 How Defenders Use the Cyber Kill Chain to Detect & Interrupt Intrusions
Each stage of the Kill Chain maps to specific defensive controls (**Detect, Deny, Disrupt, Degrade, Deceive**). If a Blue Team stops the chain at Stage 3 or Stage 4, Stage 7 (data breach) never happens!

| Kill Chain Stage | Defender Detection Signals | How Defenders Interrupt / Break the Chain |
| :--- | :--- | :--- |
| **1. Reconnaissance** | Unusual `WHOIS`/DNS queries, `404` web scraping bursts, port scan sweeps detected by **IDS/Firewall** | Minimize public OSINT leakage; disable **DNS zone transfers (`AXFR`)**; hide version banners; deploy IDS/port-scan alerts |
| **2. Weaponization** | *(Cannot directly observe on attacker's laptop)* — tracked via Threat Intelligence feeds & malware hashes | Threat intelligence sharing; understanding attacker TTPs proactively |
| **3. Delivery** | Email gateway spam/attachment alerts; WAF blocking malicious uploads or suspicious URLs | **Email filtering / DMARC / SPF**, user phishing training, **strict File Upload validation**, network proxies & firewalls |
| **4. Exploitation** | Web server `500` errors (SQLi attempts), WAF/IPS exploit signatures, anomalous child processes spawned by Apache (`www-data` running `/bin/sh`) | **Patching CVEs**, **Parameterized queries (SQLi)**, **Output encoding & CSP (XSS)**, disabling unused services (`vsftpd`, Telnet), DEP/ASLR |
| **5. Installation** | **EDR/HIDS** alerts on SUID changes, new local accounts, unauthorized `/etc/passwd` or cron modifications, webshell files written to `/uploads` | **Principle of Least Privilege**, removing risky `sudo` rules & unneeded SUID bits, File Integrity Monitoring (FIM), execution prevention in upload directories |
| **6. Command & Control (C2)** | Strange outbound connections on unusual ports (e.g., `4444`), periodic beaconing in **SIEM / NetFlow**, DNS tunneling | **Egress firewall filtering** (block outbound connections from servers to arbitrary internet IPs), TLS inspection, DNS sinkholing |
| **7. Actions on Objectives** | Large outbound data transfers, rapid `/etc/shadow` reads, mass failed logins (`Splunk` SSH alert), audit log clearing | **DLP (Data Loss Prevention)**, network segmentation, strong salted hashing (**Argon2id/bcrypt**), immutable centralized **SIEM logging**, encrypted sensitive data |

---

## 🔴🔵🟣 9. Red Team vs. Blue Team vs. Purple Team

Modern cybersecurity operations divide offensive, defensive, and collaborative functions into three color-coded teams.

```mermaid
flowchart LR
    Red["🔴 Red Team\n(Offense / Adversary Emulation)\nSimulate real attackers\nTest people, process & tech"]
    Blue["🔵 Blue Team\n(Defense / SOC & IR)\nMonitor SIEM/EDR, hunt threats\nDetect, contain & harden"]
    Purple["🟣 Purple Team\n(Collaborative Feedback Loop)\nRed & Blue work side-by-side\nTune detections & close gaps immediately"]

    Red -- "Simulated Attacks" --> Blue
    Blue -- "Detection Telemetry & Logs" --> Red
    Red <--> Purple
    Blue <--> Purple
```

### 9.1 Detailed Roles & Responsibilities

#### 🔴 Red Team (Offensive Security)
- **Mission:** Act like a real-world adversary (APT / Black Hat) using **full-scope adversary emulation**—testing technology, physical controls, and human susceptibility simultaneously.
- **Activities:** Covert reconnaissance, custom phishing, exploiting vulnerabilities, lateral movement, privilege escalation, and evading Blue Team detection to prove whether crown-jewel business objectives (e.g., accessing payroll or domain admin) can be achieved undetected.
- **Difference from Standard Pentesting:** A standard pentest aims to find *as many vulnerabilities as possible* across a defined scope within 1–2 weeks (often loudly). A Red Team exercise is **stealthy and objective-driven** (e.g., *"Obtain domain admin and exfiltrate a dummy file without alerting the SOC"*).

#### 🔵 Blue Team (Defensive Security)
- **Mission:** Protect the organization's assets 24×7 by preventing, detecting, analyzing, and responding to cyber threats.
- **Activities:**
  - Hardening servers, patching CVEs, configuring firewalls, WAFs, and EDR.
  - Monitoring **SIEM** (e.g., **Splunk** alerts for SSH brute-force, failed logins, suspicious process trees).
  - Incident Response (containment, eradication, recovery, digital forensics).
  - Threat hunting for undetected adversaries.

#### 🟣 Purple Team (Collaborative Optimization)
- **Mission:** Bridge the communication gap between Red and Blue teams. Rather than treating security as an adversarial "Red wins vs. Blue loses" game, Purple Teaming is a **joint exercise**.
- **How It Works:**
  1. Red Team executes a specific technique (e.g., Hydra SSH brute force or SUID privilege escalation) **openly** while Blue Team watches their SIEM/EDR consoles.
  2. Together they check: *Did an alert fire? Was the rule too slow? Were critical logs missing?*
  3. Blue Team immediately writes or tunes a detection rule (like the Splunk SSH alert in Practical 7), and Red Team re-runs the attack to verify detection works!

### 9.2 Team Comparison Table

| Dimension | 🔴 Red Team | 🔵 Blue Team | 🟣 Purple Team |
| :--- | :--- | :--- | :--- |
| **Primary Focus** | Attack simulation & stealthy objective achievement | Defense, monitoring, hardening & incident response | Collaboration & rapid detection-engineering feedback |
| **Mindset** | *"How do I break in without getting caught?"* | *"How do I block, detect & stop attackers fast?"* | *"How do we make Blue detect Red's exact techniques?"* |
| **Key Tools** | Kali Linux, Metasploit, Burp Suite, OSINT, custom implants | SIEM (Splunk), Nessus, IDS/IPS, EDR, Firewalls, WAF | Shared MITRE ATT&CK / Kill Chain scorecards + both toolsets |
| **Interaction Style** | Often unannounced or covert against Blue Team | Continuous 24×7 monitoring & defense | Side-by-side live workshops & iterative re-testing |
| **Deliverable** | Attack narrative & stealth gap findings | Hardened systems, tuned SIEM rules, IR playbooks | Verified detection rules & measurable MTTD/MTTR improvement |

---

## 🔍 10. VAPT vs. Penetration Test vs. Vulnerability Assessment

Students frequently confuse **Vulnerability Assessment (VA)**, **Penetration Testing (PT)**, and **VAPT**—this is one of the highest-frequency 5-mark exam questions (and also appears in Practical 2 Observation Q2).

```mermaid
flowchart LR
    VA["🔎 Vulnerability Assessment (VA)\nBroad Automated Scanning\nIdentifies potential weaknesses\nHigh volume, may have false positives"]
    PT["⚔️ Penetration Test (PT)\nGoal-Oriented Human Exploitation\nValidates & chains flaws\nMeasures real business impact"]
    VAPT["🛡️ VAPT\n(Vulnerability Assessment + Penetration Testing)\nComplete two-stage lifecycle:\n1) Broad Discovery (VA) -> 2) Deep Exploitation & PoC (PT)"]

    VA --> VAPT
    PT --> VAPT
```

### 10.1 Detailed Comparison Matrix

| Feature | 🔎 Vulnerability Assessment (VA) | ⚔️ Penetration Test (PT) | 🛡️ VAPT (Combined Lifecycle) |
| :--- | :--- | :--- | :--- |
| **Core Purpose** | Identify, classify, and list **all known/potential weaknesses** across assets | **Actively exploit** weaknesses to prove real-world risk and impact | Provide **both** broad visibility (breadth) and proven exploit impact (depth) |
| **Approach** | Mostly **automated** (Nessus, OpenVAS, Nmap NSE) + light review | Mostly **manual + targeted tools** (Burp Suite, Metasploit, manual SQLi/PrivEsc) | **Stage 1:** Automated VA sweep → **Stage 2:** Manual PT validation & chaining |
| **Exploitation Performed?** | ❌ **No** — stops at detection/banner check | ✅ **Yes** — attempts controlled exploitation & privilege escalation | ✅ **Yes** — validates critical/high findings via PoC |
| **False Positives** | **Common** (e.g., scanner misreads backported Linux patches) | **Eliminated** (only confirmed, proven issues are reported) | **Filtered out** during the PT validation phase |
| **Chained Attacks & Logic Flaws** | ❌ Poor — misses IDOR, business logic, multi-step chains | ✅ Strong — chains IDOR + XSS + PrivEsc | ✅ Strong — combines automated CVE coverage with manual chaining |
| **Duration & Cost** | Fast (hours to a couple of days), lower cost | Longer (1–3+ weeks), higher skilled effort | Comprehensive engagement (1–4 weeks) |
| **Typical Frequency** | Monthly / Quarterly / After patches | Annually or after major app/network changes | Annually / Pre-launch / Compliance mandates |
| **Output Deliverable** | Ranked list of potential CVEs & CVSS scores (e.g., Nessus report) | PoC evidence, attack path narrative, risk & remediation report | Unified VAPT Report (Executive Summary + validated findings + CVSS + Heat Map + Remediation) |

> [!TIP]
> **Simple Analogy for Exams:**
> - **Vulnerability Assessment (VA):** Walking around a house checking which windows look unlocked or old and listing them on a clipboard.
> - **Penetration Test (PT):** Actually trying to open the unlocked window, climbing inside, walking to the safe, and taking a photo of the safe door to prove a burglar could steal valuables.
> - **VAPT:** Doing the full house inspection first *and* then proving which weaknesses actually let an intruder reach the safe.

---

## 📐 11. Standards Overview: PTES & OWASP Testing Guide v4.2

To avoid ad-hoc "guessing," professional penetration testers follow recognized industry methodologies. Our syllabus focuses on two foundational standards: **PTES** (general network/infrastructure pentesting) and **OWASP Testing Guide v4.2** (web application pentesting).

### 11.1 Penetration Testing Execution Standard (PTES) Overview
**PTES** is an industry-wide standard created by experienced security practitioners to establish a consistent, repeatable baseline for penetration tests—covering everything from client contracts to post-exploitation and reporting.

PTES defines **7 structured phases**:

```mermaid
flowchart LR
    S1["1. Pre-engagement\nInteractions"] --> S2["2. Intelligence\nGathering"]
    S2 --> S3["3. Threat\nModeling"]
    S3 --> S4["4. Vulnerability\nAnalysis"]
    S4 --> S5["5. Exploitation"]
    S5 --> S6["6. Post-\nExploitation"]
    S6 --> S7["7. Reporting"]
```

| PTES Phase | Core Activities | How It Maps to Our Course |
| :--- | :--- | :--- |
| **1. Pre-engagement Interactions** | Defining scope, RoE, NDAs, written authorization, emergency contacts, timelines | Unit I (Section 6) |
| **2. Intelligence Gathering** | Passive OSINT + active footprinting of people, domains, and IPs | Unit II (Google Dorks, WHOIS, DNS, `theHarvester`, Shodan, Maltego) |
| **3. Threat Modeling** | Identifying high-value assets, likely threat actors, and realistic attack paths | Unit I (Kill Chain) & Practical 8 prioritization |
| **4. Vulnerability Analysis** | Port/service scanning, banner grabbing, Nessus scanning, manual verification | Unit II (Nmap, `enum4linux`, Nessus, CVE/CVSS) |
| **5. Exploitation** | Bypassing security controls to gain unauthorized access | Unit III (Metasploit, Password Attacks) & Unit IV (DVWA/OWASP) |
| **6. Post-Exploitation** | Determining asset value, privilege escalation, credential dumping, pivoting, cleanup | Unit III (Meterpreter, Linux/Windows PrivEsc, `/etc/shadow`) |
| **7. Reporting** | Writing Executive Summary, Technical Findings, CVSS scores, Heat Map, Remediation | Unit V & Capstone Project |

> [!NOTE]
> Notice why PTES has **7 phases** while the classic Ethical Hacking model has **5 phases**: PTES explicitly adds **Pre-engagement Interactions** (legal/scoping) at the start, **Threat Modeling** in the middle, and **Reporting** at the end!

### 11.2 OWASP Testing Guide v4.2 (WSTG v4.2) Overview
The **OWASP Web Security Testing Guide (WSTG / Testing Guide v4.2)** is the premier open-source standard specifically dedicated to **web application and API penetration testing** (directly supporting Unit IV and Practicals 5–6).

- **Purpose:** Provides a structured, repeatable testing checklist and methodology for developers, QA engineers, and web pentesters to test web applications against the **OWASP Top 10** and beyond.
- **How Testing Is Organized (11/12 Core Testing Categories in v4.2):**

| WSTG Category Code | Testing Category | Example Tests Covered (Related to Our Syllabus) |
| :--- | :--- | :--- |
| `WSTG-INFO` | **Information Gathering** | Search engine recon (Google Dorks), HTTP fingerprinting, server headers |
| `WSTG-CONF` | **Configuration & Deployment** | Default credentials, HTTP methods, directory listing (`A05`) |
| `WSTG-IDNT` | **Identity Management** | Username enumeration, account provisioning workflows |
| `WSTG-ATHN` | **Authentication Testing** | Brute-force testing (DVWA + Burp Intruder), cleartext credentials (`A02`/`A07`) |
| `WSTG-ATHZ` | **Authorization Testing** | IDOR (`A01 Broken Access Control`), privilege escalation across roles |
| `WSTG-SESS` | **Session Management** | Cookie attributes (`HttpOnly`, `Secure`), XSS cookie theft, **CSRF** |
| `WSTG-INPV` | **Input Validation Testing** | **SQL Injection** (Error & UNION-based), **Reflected/Stored/DOM XSS**, Command Injection (`A03`) |
| `WSTG-ERRH` | **Error Handling** | Verbose SQL/stack-trace errors leaking DB structure |
| `WSTG-CRYP` | **Weak Cryptography** | Cleartext HTTP transmission, weak MD5 password hashing (`A02`) |
| `WSTG-BUSL` | **Business Logic Testing** | File upload type bypasses, workflow tampering |
| `WSTG-CLNT` | **Client-Side Testing** | **DOM-based XSS**, client-side validation bypass via Burp Repeater |

- **SDLC Integration:** OWASP Testing Guide v4.2 advocates integrating security testing across the **Software Development Lifecycle (SDLC)**—not waiting until deployment—using both manual inspection (Burp Suite) and automated tooling.

---

## 💻 12. Virtual Lab Setup Overview (Kali Linux, Metasploitable 2, DVWA)

An ethical hacker **never practices on live public websites or campus servers**. All hands-on labs in this course run inside a **completely isolated virtual lab** hosted on your own machine via VirtualBox or VMware.

### 12.1 Core Lab Components

| Component | Role in Lab | Key Installed Features / Tools | Default Lab Credentials *(Lab Only!)* |
| :--- | :--- | :--- | :--- |
| **Kali Linux** | **Attacker Workstation** | Debian-based security OS pre-loaded with `nmap`, `theHarvester`, `dig`, `whois`, `enum4linux`, `msfconsole`/`msfvenom`, **Burp Suite Community**, `john`, `hashcat`, `hydra`, `rockyou.txt`, plus **Nessus Essentials** installed separately | Set during Kali VM setup (e.g., `kali:kali`) |
| **Metasploitable 2** | **Intentionally Vulnerable Target Server** | Ubuntu-based VM packed with deliberately insecure services: `vsftpd 2.3.4` (port 21), OpenSSH (22), Telnet (23), SMTP (25), Apache/PHP (80), Samba (139/445), MySQL (3306), PostgreSQL (5432), Tomcat (8180) | `msfadmin:msfadmin` |
| **DVWA (Damn Vulnerable Web Application)** | **Intentionally Vulnerable PHP/MySQL Web App** | Hosted on Metasploitable 2 (or standalone LAMP VM) at `http://<target-ip>/dvwa`. Includes tunable security levels (**Low, Medium, High, Impossible**) for Brute Force, Command Injection, CSRF, File Upload, SQLi, Reflected/Stored/DOM XSS | `admin:password` |

### 12.2 Why Host-Only Networking Is Used (Network Isolation Design)

| VirtualBox/VMware Network Mode | Internet Access? | Host ↔ VM Access? | VM ↔ VM Access? | Safe for Metasploitable 2 / DVWA? |
| :--- | :---: | :---: | :---: | :---: |
| **Host-Only Adapter** | ❌ No | ✅ Yes | ✅ Yes | ✅ **YES (Recommended)** — completely isolated from LAN/Internet |
| **Internal Network** | ❌ No | ❌ No | ✅ Yes | ✅ **YES** (even stricter; Kali + Target only) |
| **NAT** | ✅ Outbound | ❌ Port-forward needed | ⚠️ Depends (NAT Network) | ⚠️ Moderate risk for outbound malware |
| **Bridged Adapter** | ✅ Full LAN/Internet | ✅ Yes | ✅ Yes | ❌ **DANGEROUS** — exposes Metasploitable 2 backdoors to the entire Wi-Fi/LAN! |

### 12.3 Lab Verification Workflow (Practical 1 Baseline)
1. Confirm both **Kali Linux** and **Metasploitable 2** adapters are set to the **same Host-Only network** (e.g., `vboxnet0` / `192.168.56.0/24`).
2. On Kali, run `ifconfig` (or `ip a`) to confirm Kali's IP (e.g., `192.168.56.101`).
3. On Metasploitable 2 console, log in (`msfadmin:msfadmin`) and run `ifconfig` to record Target IP (e.g., `192.168.56.102`).
4. Verify reachability from Kali:
   ```bash
   ping -c 3 192.168.56.102
   nmap -sV -p 21,22,80 192.168.56.102
   ```
5. Open Firefox on Kali and navigate to `http://192.168.56.102/dvwa/` → log in with `admin` / `password` → set **DVWA Security** to **Low** (or **Medium** when testing filter bypasses).
6. Confirm **Nessus Essentials** service is running (`sudo systemctl start nessusd`) and accessible at `https://localhost:8834`.

---

## 📝 13. Exam Question Bank & Quick Revision Checklist

### 13.1 Short Questions (2–3 Marks Each)

1. **Differentiate between a Grey Hat hacker and a Bug Bounty hunter.**
   - *Model Answer:* A **Grey Hat** probes systems *without prior authorization* (illegal under IT Act 2000), even if intending to report the flaw. A **Bug Bounty hunter** tests strictly within the published scope and rules of an organization's official bounty program (e.g., HackerOne/Bugcrowd), meaning they have **explicit authorization** and operate as a **White Hat**.
2. **State the penalty and offense under Section 66C of the IT Act 2000.**
   - *Model Answer:* **Section 66C (Identity Theft)** punishes anyone who fraudulently or dishonestly uses the electronic signature, password, or any other unique identification feature of another person. Penalty: **imprisonment up to 3 years and fine up to ₹1,00,000**.
3. **Why is a Non-Disclosure Agreement (NDA) critical in penetration testing?**
   - *Model Answer:* It legally protects confidential client infrastructure details shared before testing *and* prevents disclosure of discovered vulnerabilities, PoC evidence, and the final VAPT report after testing.
4. **What is the difference between Phase 5 (Covering Tracks) for a Black Hat vs. an Ethical Hacker?**
   - *Model Answer:* A Black Hat **deletes/alters security logs** to hide forensic evidence. An Ethical Hacker **never deletes client logs**; instead, they perform **artifact cleanup** (removing test webshells, temporary accounts, and payloads) while leaving audit logs intact.
5. **List the 7 phases of PTES in order.**
   - *Model Answer:* (1) Pre-engagement Interactions, (2) Intelligence Gathering, (3) Threat Modeling, (4) Vulnerability Analysis, (5) Exploitation, (6) Post-Exploitation, (7) Reporting.

---

### 13.2 Medium & Long Questions (5–10 Marks Each)

#### Q1. Explain the IT Act 2000 provisions relevant to Ethical Hacking: Sections 43, 65, 66B, 66C, and 66F. *(8–10 Marks)*
> **Structure your answer cleanly:**
> - Brief intro explaining why authorization separates legal VAPT from cybercrime in India.
> - Detailed table or subheadings for **Section 43** (Civil damages for unauthorized access/copying/DoS/contaminants), **Section 65** (Tampering with computer source code — up to 3 yrs / ₹2 lakh), **Section 66B** (Dishonestly receiving stolen computer resource — up to 3 yrs / ₹1 lakh), **Section 66C** (Identity theft using passwords/unique IDs — up to 3 yrs & ₹1 lakh), and **Section 66F** (Cyber Terrorism threatening sovereignty/critical infrastructure — up to life imprisonment).
> - Conclude with **What happens if you test without permission** (civil liability, criminal FIR, equipment seizure, career/certification consequences).

#### Q2. Describe the 5 Phases of Ethical Hacking in depth with a real-world example at each phase, and map them to the Cyber Kill Chain. *(10 Marks)*
> **Structure your answer cleanly:**
> - Draw the **5-Phase flow** (Reconnaissance → Scanning & Enumeration → Gaining Access → Maintaining Access → Covering Tracks).
> - For each phase: give **Objective + Tools/Commands + Real-World Example**.
> - Draw the **7-stage Cyber Kill Chain** (Reconnaissance, Weaponization, Delivery, Exploitation, Installation, C2, Actions on Objectives) and show the **1-to-1 mapping table** plus **how defenders interrupt at each stage** (DNS AXFR disable, email filtering, patching/parameterized queries, EDR/least privilege, egress filtering, SIEM/DLP).

#### Q3. Distinguish between Vulnerability Assessment (VA), Penetration Testing (PT), and VAPT. Also compare Red Team, Blue Team, and Purple Team. *(8–10 Marks)*
> **Structure your answer cleanly:**
> - Use the **VA vs. PT vs. VAPT** comparison table (Automation vs. Manual, Exploitation Yes/No, False Positives, Chaining, Output).
> - Use the **Red vs. Blue vs. Purple Team** comparison table explaining Offense, Defense, and Collaborative Detection Tuning.

---

### 13.3 ✅ Unit I Mastery Checklist
- [ ] I can define hacking, vulnerability, threat, exploit, and risk.
- [ ] I can distinguish all 6 hacker types (White, Black, Grey, Hacktivist, Script Kiddie, Nation-State).
- [ ] I can explain why companies pay for pentests and how ethical hacking strengthens defense.
- [ ] I have memorized **IT Act 2000 Sections 43, 65, 66B, 66C, and 66F** with their offenses and penalties.
- [ ] I can explain **Written Authorization, RoE, NDA, Scope Definition**, and consequences of unauthorized testing.
- [ ] I can trace all **5 Phases of Ethical Hacking** with real-world examples.
- [ ] I can map the **7-Stage Cyber Kill Chain** to the 5 phases and explain attacker mindset + defender interruption per stage.
- [ ] I can compare **Red vs. Blue vs. Purple Teams** and **VAPT vs. PT vs. VA**.
- [ ] I know the **7 phases of PTES**, the purpose of **OWASP Testing Guide v4.2**, and why our **Kali + Metasploitable 2 + DVWA** lab runs on a **Host-Only** network.
