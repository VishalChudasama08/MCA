# 📄 Unit V: VAPT Reporting, CVSS v3.1 Calculation, Remediation, Ethics & Certifications

> [!NOTE]
> **Unit V Syllabus Snapshot — L J Institute of Computer Applications (MCA Sem III)**
> - **Exam Weightage:** `15%` | **Teaching Hours:** `6 Hours` | **Capstone Weightage:** Drives the **`30-Mark` Full VAPT Report**!
> - **Course Objective Covered:** **CO5** — *Write a complete VAPT report containing Executive Summary, technical findings with CVSS scores, evidence screenshots, and remediation recommendations.*
> - **Navigation:** [⬅️ Unit IV](./Unit_4_Web_Application_Security_OWASP_and_DVWA_Exploitation.md) | [Course Index](./00_Course_Overview_Practicals_and_Capstone.md)

---

## 📑 Table of Contents

1. [📑 Penetration Test Report Structure (Complete Deliverable Blueprint)](#-1-penetration-test-report-structure-complete-deliverable-blueprint)
2. [🧮 CVSS v3.1 Base Score Calculation Walked Through With Examples](#-2-cvss-v31-base-score-calculation-walked-through-with-examples)
3. [🗺️ Risk Heat Map (Likelihood vs. Impact)](#️-3-risk-heat-map-likelihood-vs-impact)
4. [🛠️ Remediation Strategies (5 Core Defence Pillars)](#️-4-remediation-strategies-5-core-defence-pillars)
5. [📦 The Complete VAPT Deliverable Package](#-5-the-complete-vapt-deliverable-package)
6. [⚖️ Professional Ethics, Responsible Disclosure & Bug Bounty Platforms](#️-6-professional-ethics-responsible-disclosure--bug-bounty-platforms)
7. [🎓 Cybersecurity Certification Pathways & Course Mapping](#-7-cybersecurity-certification-pathways--course-mapping)
8. [📝 Exam Question Bank & Quick Revision Checklist](#-8-exam-question-bank--quick-revision-checklist)

---

## 📑 1. Penetration Test Report Structure (Complete Deliverable Blueprint)

Even the most brilliant technical exploitation fails if the client cannot understand **what is broken, why it matters to the business, and exactly how to fix it**. A professional Penetration Test (VAPT) Report serves **two completely different audiences** inside the same document:
- **Executives & Managers (CISO, CEO, Board):** Read the **Cover Page**, **Executive Summary**, **Risk Heat Map**, and **Remediation Priority Table** to make budget and risk decisions.
- **Developers & Sysadmins (IT/DevOps/AppSec):** Read **Scope & Methodology** and **Technical Findings** (with PoC commands, screenshots, CVEs, and fixes) to reproduce and patch every bug.

```mermaid
flowchart TD
    R["📄 Complete VAPT Report"]
    R --> S1["1. Cover Page\n(Tester, Date, Target, Scope, Classification)"]
    R --> S2["2. Executive Summary (1 Page Non-Technical)\n(What was found, Overall Risk, Top 3 Recommendations)"]
    R --> S3["3. Scope & Methodology\n(Tools used, Testing Approach, Timeframe)"]
    R --> S4["4. Technical Findings\n(Title, CVSS v3.1, Affected System, Description,\nPoC/Screenshot, Business Impact, Remediation, CVE/CWE)"]
    R --> S5["5. Risk Heat Map &\nRemediation Priority Table"]
    R --> S6["6. Conclusion"]
```

---

### 1.1 Cover Page
The Cover Page establishes document identity, ownership, and strict confidentiality from the very first page.

| Required Cover Page Field | Purpose | Concrete Lab / Capstone Example |
| :--- | :--- | :--- |
| **Report Title** | Identifies engagement type and client | *Vulnerability Assessment & Penetration Testing (VAPT) Report — Acme Lab Infrastructure* |
| **Tester / Author Name(s)** | Accountability and point of contact | *Vishal Patel — Security Analyst (MCA Sem III)* |
| **Date & Version** | Tracks assessment currency (security is point-in-time!) | *15 November 2026 — Version 1.0 (Final)* |
| **Target / Client Organization** | Names the assessed system/organization | *Metasploitable 2 & DVWA Web Portal (`192.168.56.102`)* |
| **Scope Summary** | Brief scope descriptor on cover | *External/Internal Host-Only Network & Web Application Assessment* |
| **Classification Marking** | Legal handling notice protecting sensitive vulnerabilities | **`CONFIDENTIAL — CLIENT EYES ONLY`** |

---

### 1.2 Executive Summary (`1 Page`, Strictly Non-Technical)
The **Executive Summary** must fit on **one clean page** and contain **zero deep technical jargon** (no raw SQL queries, no Nmap flags, no PHP syntax). A non-technical CEO should read it in 2 minutes and immediately know:
1. **What Was Assessed & Overall Posture (1 short paragraph):** Purpose of the test, scope tested, and an explicit **Overall Risk Rating** (`Critical`, `High`, `Medium`, or `Low`).
2. **What Was Found (Summary Counts + Key Business Risk):** e.g., *"Testing uncovered 6 vulnerabilities (2 Critical, 2 High, 1 Medium, 1 Low), demonstrating that an external attacker could gain full administrative control of the server and extract all user credentials."*
3. **Top 3 Strategic Recommendations:** Clear, prioritized, plain-English action items with timelines (e.g., *"1. Decommission/patch the backdoored FTP service immediately; 2. Update database queries to parameterized statements and upgrade MD5 password hashing to Argon2id; 3. Enforce strict input encoding and file-upload allow-lists on the web portal."*).

> [!WARNING]
> **Common Capstone Mistake (10-Mark Report Structure Rubric):** Writing `"We ran nmap -sS -sV and exploited UNION SELECT user, password FROM users#"` inside the Executive Summary loses marks! Keep SQL commands, port numbers, and shell payloads inside **Technical Findings**, and translate business risk (*"unauthorized extraction of all customer account records"*) in the Executive Summary.

---

### 1.3 Scope & Methodology
Defines the exact boundaries and repeatable standards followed during the test:
- **In-Scope & Out-of-Scope Assets:** Exact IPs, subnets, URLs (`http://192.168.56.102/dvwa`), and exclusions (e.g., DoS forbidden).
- **Testing Approach:** Black-box / Grey-box / White-box; aligned with **5 Phases of Ethical Hacking**, **PTES**, and **OWASP Testing Guide v4.2**.
- **Tools Used:** `Nmap`, `Nessus Essentials`, `theHarvester`, `dig`/`whois`, `enum4linux`, `Metasploit Framework`, `Burp Suite Community Edition`, `John the Ripper`, `Hashcat`, `Hydra`.
- **Timeframe:** Exact start date, end date, testing hours, and report delivery date.

---

### 1.4 Technical Findings Section (All 8 Mandatory Fields)
Every single vulnerability documented in the report **must** include all **8 syllabus-mandated fields**:

| # | Required Field | What Must Be Included |
| :---: | :--- | :--- |
| **1** | **Title** | Clear, specific vulnerability name (e.g., *Unauthenticated Remote Code Execution via vsftpd 2.3.4 Backdoor*) |
| **2** | **Severity** | **CVSS v3.1 numeric score + vector string + qualitative rating** (`Critical` / `High` / `Medium` / `Low` / `Informational`) |
| **3** | **Affected System / Component** | Exact IP, port, service, or URL parameter (e.g., `192.168.56.102:21/tcp (vsftpd 2.3.4)` or `/dvwa/vulnerabilities/sqli/ (id)`) |
| **4** | **Vulnerability Description** | Technical explanation of *why* the flaw exists (root cause, missing control, or misconfiguration) |
| **5** | **Proof of Concept (PoC) / Evidence** | Exact reproducible steps, commands/payloads, HTTP request/response, and **labelled evidence screenshot(s)** (`id`, `hashdump`, SQLi output) |
| **6** | **Business Impact** | Real-world consequence to confidentiality, integrity, availability, regulatory compliance, and finances |
| **7** | **Remediation Recommendation** | Concrete, actionable fix (exact patch/upgrade, secure configuration snippet, parameterized query, least privilege) |
| **8** | **Reference** | Official **CVE number** (e.g., `CVE-2011-2523`) and/or **CWE ID** (e.g., `CWE-89` SQL Injection, `CWE-79` XSS, `CWE-434` Unrestricted Upload) |

#### Copy-Ready Technical Finding Template (For Your Capstone!)
```markdown
### Finding #1: SQL Injection in DVWA User Lookup Endpoint
- **Severity:** 🔴 **Critical** — **CVSS v3.1: 9.8** (`CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H`) *(or High if behind auth)*
- **Affected System / Component:** `http://192.168.56.102/dvwa/vulnerabilities/sqli/` (Parameter: `id`)
- **Reference:** `CWE-89` (Improper Neutralization of Special Elements used in an SQL Command)

#### Vulnerability Description
The `id` parameter is concatenated directly into a backend MySQL `SELECT` statement without prepared statements or input validation, allowing attacker-supplied SQL syntax to modify query execution.

#### Proof of Concept (PoC) / Evidence
1. Entered `1'` in the User ID field; MySQL returned a syntax error confirming injection.
2. Enumerated columns via `1' ORDER BY 2#` and `1' ORDER BY 3#` (failed -> 2 columns).
3. Extracted all user credentials using payload: `1' UNION SELECT user, password FROM users#`.
- *[Insert Labelled Screenshot: Figure 1.1 — UNION SELECT dumping usernames and MD5 hashes]*

#### Business Impact
An attacker can read the entire application database—exposing all user credentials (stored as weak unsalted MD5 hashes), PII, and session tokens—leading to full account takeover and regulatory breach penalties.

#### Remediation Recommendation
Replace dynamic string concatenation with **Parameterized Queries (Prepared Statements)** using PHP PDO or `mysqli_prepare()`, disable verbose database errors in production, and migrate MD5 password hashes to **Argon2id** or **bcrypt**.
```

---

## 🧮 2. CVSS v3.1 Base Score Calculation Walked Through With Examples

To score `5/5` on **CVSS Accuracy** in the Capstone and solve exam numericals confidently, you must know the official **CVSS v3.1 metric weights** and **Base Score equations**.

### 2.1 Official CVSS v3.1 Metric Value Weights Table

| Metric | Value | Code | Numeric Weight |
| :--- | :--- | :---: | :---: |
| **Attack Vector (`AV`)** | Network | `N` | **`0.85`** |
| | Adjacent | `A` | `0.62` |
| | Local | `L` | `0.55` |
| | Physical | `P` | `0.20` |
| **Attack Complexity (`AC`)** | Low | `L` | **`0.77`** |
| | High | `H` | `0.44` |
| **Privileges Required (`PR`)** | None | `N` | **`0.85`** |
| | Low | `L` | `0.62` *(if `S:U`)* / **`0.68`** *(if `S:C`)* |
| | High | `H` | `0.27` *(if `S:U`)* / **`0.50`** *(if `S:C`)* |
| **User Interaction (`UI`)** | None | `N` | **`0.85`** |
| | Required | `R` | **`0.62`** |
| **Confidentiality (`C`) / Integrity (`I`) / Availability (`A`)** | High | `H` | **`0.56`** |
| | Low | `L` | **`0.22`** |
| | None | `N` | **`0.00`** |

> [!IMPORTANT]
> **Watch the Scope Rule on `PR`!** If **Scope is Changed (`S:C`)**, `PR:L` jumps from `0.62` → `0.68` and `PR:H` jumps from `0.27` → `0.50`. `PR:N` stays `0.85` in both cases.

### 2.2 Official CVSS v3.1 Base Score Equations

1. **Impact Sub-Score (`ISS`):**
   $$\text{ISS} = 1 - \left[(1 - \text{Confidentiality}) \times (1 - \text{Integrity}) \times (1 - \text{Availability})\right]$$

2. **Impact Score (depends on `Scope`):**
   - **If Scope Unchanged (`S:U`):**
     $$\text{Impact} = 6.42 \times \text{ISS}$$
   - **If Scope Changed (`S:C`):**
     $$\text{Impact} = 7.52 \times (\text{ISS} - 0.029) - 3.25 \times (\text{ISS} - 0.02)^{15}$$

3. **Exploitability Sub-Score:**
   $$\text{Exploitability} = 8.22 \times \text{AV} \times \text{AC} \times \text{PR} \times \text{UI}$$

4. **Final Base Score:**
   - If $\text{Impact} \le 0$, then $\text{BaseScore} = 0$.
   - **If Scope Unchanged (`S:U`):**
     $$\text{BaseScore} = \text{Roundup}\left(\min\left[\text{Impact} + \text{Exploitability},\; 10\right]\right)$$
   - **If Scope Changed (`S:C`):**
     $$\text{BaseScore} = \text{Roundup}\left(\min\left[1.08 \times (\text{Impact} + \text{Exploitability}),\; 10\right]\right)$$

   *(Note: **`Roundup()`** rounds **up** to the nearest `0.1` decimal—e.g., `9.76` → `9.8`, `6.006` → `6.1`, `5.394` → `5.4`!)*

---

### 2.3 Worked Example 1: Typical Backdoor (Network Exploitable, No Auth, Full C/I/A)
*(Example: `vsftpd 2.3.4` backdoor opening a remote `root` shell on port `6200`)*

1. **Assign Metrics & Weights:**
   - **Attack Vector (`AV:N`):** Exploitable remotely over the network → `0.85`
   - **Attack Complexity (`AC:L`):** Reliable, repeatable with `:)` username → `0.77`
   - **Privileges Required (`PR:N`):** No credentials needed → `0.85`
   - **User Interaction (`UI:N`):** Zero user action needed → `0.85`
   - **Scope (`S:U`):** Exploits the target host's FTP service and compromises that same host (`S:U`)
   - **Confidentiality (`C:H`):** Full root access to all files (`/etc/shadow`) → `0.56`
   - **Integrity (`I:H`):** Full root ability to alter any file/binary → `0.56`
   - **Availability (`A:H`):** Full ability to shut down/destroy target host → `0.56`
   - **Vector String:** `CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H`

2. **Compute `ISS`:**
   $$\text{ISS} = 1 - \left[(1 - 0.56) \times (1 - 0.56) \times (1 - 0.56)\right] = 1 - (0.44)^3 = 1 - 0.085184 = 0.914816$$

3. **Compute `Impact` (`S:U`):**
   $$\text{Impact} = 6.42 \times 0.914816 = 5.873119$$

4. **Compute `Exploitability`:**
   $$\text{Exploitability} = 8.22 \times 0.85 \times 0.77 \times 0.85 \times 0.85 = 3.887043$$

5. **Compute Final Base Score (`S:U`):**
   $$\text{BaseScore} = \text{Roundup}\left(\min\left[5.873119 + 3.887043,\; 10\right]\right) = \text{Roundup}(9.760162) = \mathbf{9.8\; (\text{Critical})}$$

---

### 2.4 Worked Example 2: Stored XSS (Network, Low Complexity, User Interaction, Partial Impact)
*(Example: Stored XSS in a guestbook/comment section. Note: In CVSS v3.1, XSS injects payload into the **Web Server**, but the JavaScript executes inside the **Victim's Browser**—two separate security authorities, so **Scope is Changed (`S:C`)** and C/I impact is **Low (`L`)**!)*

Let's walk through the standard unauthenticated Stored XSS (`PR:N`) and also note authenticated DVWA Stored XSS (`PR:L`):

1. **Assign Metrics & Weights (`PR:N` case — public guestbook):**
   - **Attack Vector (`AV:N`):** Over HTTP network → `0.85`
   - **Attack Complexity (`AC:L`):** Fires deterministically for every visitor → `0.77`
   - **Privileges Required (`PR:N`):** Any unauthenticated visitor can post *(use `PR:L = 0.68` if login required like DVWA)* → `0.85`
   - **User Interaction (`UI:R`):** Victim must visit/view the guestbook page in their browser → `0.62`
   - **Scope (`S:C`):** Payload stored on Web Server executes in Victim's Browser → **Changed (`C`)**
   - **Confidentiality (`C:L`):** Partial/limited read (reads non-HttpOnly cookies/DOM on that origin) → `0.22`
   - **Integrity (`I:L`):** Partial alteration of page DOM / actions in victim's browser → `0.22`
   - **Availability (`A:N`):** Does not crash the server → `0.00`
   - **Vector String:** `CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N`

2. **Compute `ISS`:**
   $$\text{ISS} = 1 - \left[(1 - 0.22) \times (1 - 0.22) \times (1 - 0.00)\right] = 1 - (0.78 \times 0.78 \times 1.0) = 1 - 0.6084 = 0.3916$$

3. **Compute `Impact` (`S:C`):**
   $$\text{Impact} = 7.52 \times (0.3916 - 0.029) - 3.25 \times (0.3916 - 0.02)^{15}$$
   $$\text{Impact} = 7.52 \times 0.3626 - 3.25 \times (0.3716)^{15} = 2.726752 - 0.000001 \approx 2.726751$$

4. **Compute `Exploitability`:**
   $$\text{Exploitability} = 8.22 \times 0.85 \times 0.77 \times 0.85 \times 0.62 = 2.835255$$

5. **Compute Final Base Score (`S:C`):**
   $$\text{BaseScore} = \text{Roundup}\left(\min\left[1.08 \times (2.726751 + 2.835255),\; 10\right]\right) = \text{Roundup}(6.006966) = \mathbf{6.1\; (\text{Medium})}$$

   > [!TIP]
   > **Authenticated Stored XSS Note (e.g., DVWA Logged-in User):** If posting the guestbook comment requires a standard logged-in user (`PR:L`, weight `0.68` under `S:C`), Exploitability drops to `8.22 × 0.85 × 0.77 × 0.68 × 0.62 = 2.268204`, giving `Roundup(1.08 × (2.726751 + 2.268204)) = Roundup(5.394551) =` **`5.4 (Medium)`**!

---

### 2.5 Comparing and Justifying Severity Ratings

| Vulnerability | CVSS v3.1 Score | Rating | Key Justification Drivers |
| :--- | :---: | :---: | :--- |
| **Backdoor (`vsftpd 2.3.4`)** | **`9.8`** | 🔴 **Critical** | Unauthenticated (`PR:N`), zero user click (`UI:N`), remote (`AV:N`), complete CIA loss (`C:H/I:H/A:H` — instant root shell) |
| **DVWA SQLi (`UNION SELECT`)** | **`9.8` / `8.8`** | 🔴 **Critical** / 🟠 **High** | `9.8` if unauthenticated endpoint; `8.8` (`PR:L`) if behind DVWA login, still High/Critical due to full DB credential disclosure |
| **Stored XSS (Public / Auth)** | **`6.1` / `5.4`** | 🟡 **Medium** | Requires victim to visit page (`UI:R`) and only grants partial (`L`) browser-origin access (`C:L/I:L/A:N`), though `S:C` raises risk |
| **Apache Version Header Leak** | **`3.7` / `0.0`** | 🟢 **Low** / 🔵 **Info** | No direct compromise (`I:N/A:N`); aids attacker recon only |

---

## 🗺️ 3. Risk Heat Map (Likelihood vs. Impact)

A **Risk Heat Map** is a visual **Likelihood × Impact matrix** included right after the Executive Summary (or alongside Technical Findings) so non-technical stakeholders can see the overall risk distribution at a single glance.

### 3.1 Conceptual 4×4 / 5×5 Risk Heat Map Grid

| Likelihood \ Impact | 🟢 Low Impact | 🟡 Medium Impact | 🟠 High Impact | 🔴 Critical Impact |
| :--- | :---: | :---: | :---: | :---: |
| **🔴 High Likelihood** *(Trivial exploit, public tool, internet-facing)* | 🟡 Medium | 🟠 High | 🔴 Critical | 🔴 **Critical** *(F1: Backdoor, F2: SQLi)* |
| **🟠 Medium Likelihood** *(Requires user click or basic auth)* | 🟢 Low | 🟡 **Medium** *(F4: Stored XSS, F5: CSRF)* | 🟠 **High** *(F3: File Upload Auth)* | 🔴 Critical |
| **🟡 Low Likelihood** *(Requires local shell or complex race condition)* | 🟢 Low | 🟡 Medium | 🟡 **Medium / High** *(F6: SUID PrivEsc)* | 🟠 High |
| **🟢 Very Low Likelihood** *(Physical access or unlikely edge case)* | 🔵 Info / Low | 🟢 Low | 🟡 Medium | 🟡 Medium |

```mermaid
quadrantChart
    title Risk Heat Map — Plotting Findings by Likelihood vs. Impact
    x-axis Low Impact --> Critical Impact
    y-axis Low Likelihood --> High Likelihood
    quadrant-1 Critical Priority (Fix Immediately)
    quadrant-2 High / Medium Priority (Monitor & Harden)
    quadrant-3 Low Priority (Maintenance Backlog)
    quadrant-4 Targeted Hardening (Chained / Defense-in-Depth)
    "F1: vsftpd Backdoor (9.8)": [0.95, 0.92]
    "F2: DVWA SQLi Dump (8.8-9.8)": [0.90, 0.88]
    "F3: PHP File Upload RCE (8.8)": [0.85, 0.72]
    "F4: Stored XSS (6.1)": [0.52, 0.65]
    "F5: Weak SSH / Brute Force (7.5)": [0.75, 0.78]
    "F6: SUID PrivEsc (7.8)": [0.82, 0.42]
    "F7: Directory Listing (5.3)": [0.35, 0.60]
```

### 3.2 How to Plot Any Finding on the Heat Map
1. **Determine Likelihood (Y-Axis):** Look at CVSS Exploitability (`AV`, `AC`, `PR`, `UI`), public exploit availability (Metasploit module exists?), and network exposure.
2. **Determine Impact (X-Axis):** Look at CIA Triad damage + **Business Impact** (does it expose PII, passwords, financial data, or `root` control?).
3. **Plot Finding IDs (`F1`, `F2`...)** inside the grid cells and pair it with a **Remediation Priority Table** (listing Priority Rank, Finding ID, Severity, Owner, Target SLA, and Action).

---

## 🛠️ 4. Remediation Strategies (5 Core Defence Pillars)

Finding vulnerabilities is only half the job—recommending practical, root-cause **remediation strategies** is what actually reduces client risk. The syllabus highlights **five core remediation strategies**:

```mermaid
flowchart LR
    REM["🛠️ 5 Core Remediation Strategies"]
    REM --> R1["1. Patching\n(Fix CVEs & Outdated Libraries)"]
    REM --> R2["2. Secure Configuration\n(Harden Defaults, Headers, ACLs)"]
    REM --> R3["3. Principle of Least Privilege\n(Limit Users, sudo, SUID, DB Roles)"]
    REM --> R4["4. Input Validation\n(Allow-Lists, Length, Type, Uploads)"]
    REM --> R5["5. Output Encoding\n(HTML/JS Context Escaping + CSP)"]
```

### 4.1 Strategy 1: Patching & Dependency Management
- **What It Fixes:** Known CVEs in operating systems, servers, and third-party libraries (e.g., `vsftpd 2.3.4` backdoor, `Samba 3.0.20`, outdated Apache/PHP, OWASP `A06 Vulnerable Components`).
- **How to Implement:**
  - Maintain an asset & software inventory (SBOM).
  - Apply vendor security updates regularly (`apt update && apt upgrade` / automated patch cycles).
  - Test patches in staging before production rollout, prioritizing internet-facing Critical/High CVEs first.
  - Replace end-of-life (EOL) unsupported software immediately.

### 4.2 Strategy 2: Secure Configuration (Hardening)
- **What It Fixes:** OWASP `A05 Security Misconfiguration`, default passwords, unnecessary open ports, insecure SMB/SNMP/DNS settings.
- **Concrete Hardening Actions from This Course:**
  - Change all default credentials (`msfadmin:msfadmin`, `admin:password`, SNMP `public`/`private`).
  - Disable unused services (`Telnet`, unencrypted `FTP`) and restrict DNS zone transfers (`AXFR`) to secondary nameservers only.
  - Disable Apache directory listing (`Options -Indexes`), hide verbose server/error banners (`ServerTokens Prod`), and enforce HTTPS (`TLS 1.2/1.3`) + security headers (`CSP`, `SameSite`, `HttpOnly`, `X-Content-Type-Options: nosniff`).
  - Disable PHP execution inside `/uploads/` directories.

### 4.3 Strategy 3: Principle of Least Privilege (PoLP)
- **What It Fixes:** Privilege escalation (`Unit III`), lateral movement, and excessive damage if a single service is breached.
- **Core Rule:** Every user, application, service account, and database connection should receive **only the minimum permissions strictly required** to perform its intended function—and nothing more.
- **Concrete Examples from This Course:**
  - Never run a web server or database as `root` / `SYSTEM`; run Apache as isolated `www-data`.
  - Audit `/etc/sudoers` (`sudo -l`)—never grant `sudo` to editors/utilities (`vim`, `find`, `less`), and remove unneeded **SUID (`4000`)** bits.
  - Ensure the web app's MySQL account (`dvwa_user`) only has `SELECT/INSERT/UPDATE` on the `dvwa` database—**not** `FILE` privilege or `DROP` across all databases.
  - Lock down Windows service registry ACLs and separate normal user accounts from admin accounts.

### 4.4 Strategy 4: Input Validation (Allow-Listing + Parameterization)
- **What It Fixes:** File upload RCE, command injection, numeric/type abuse, and complements SQLi/SSRF defenses.
- **Core Rule:** **Never trust client-side checks** (HTML `maxlength`, `<select>`, JavaScript validation, or `Content-Type` headers—all bypassed in Burp!). Always validate **server-side** using **Allow-Listing** (defining what *is* valid) rather than Blacklisting (trying to guess bad patterns like `str_replace('<script>')`).
- **Concrete Examples:**
  - Reject any `user_id` that is not a positive integer (`ctype_digit()` / `filter_var($id, FILTER_VALIDATE_INT)`).
  - For File Uploads: validate extension against an allow-list (`['jpg', 'png']`), verify real **magic bytes**, rename to UUID, and store outside web root.
  - For SQL: pair input validation with **Parameterized Queries (Prepared Statements)** as the primary SQLi defense.
  - For SSRF: allow-list approved domains and block private/loopback/metadata IP ranges.

### 4.5 Strategy 5: Output Encoding (Context-Aware Escaping)
- **What It Fixes:** Cross-Site Scripting (**Reflected XSS**, **Stored XSS**, **DOM XSS**).
- **Core Rule:** Before inserting *any* dynamic/user-supplied data into an HTML document, attribute, URL, or JavaScript block, convert special characters into **safe literal representations** for that exact browser context so the browser displays them as text instead of executing them as code.
- **Concrete Examples:**
  - **HTML Body Context (PHP):** `htmlspecialchars($input, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8')` converts `<script>` into `&lt;script&gt;`.
  - **DOM Context (JavaScript):** Use `element.textContent = userInput` instead of `element.innerHTML = userInput`.
  - **Defense-in-Depth Pairing:** Combine Output Encoding with **Content Security Policy (CSP)** and **`HttpOnly`** cookies.

### 4.6 Remediation Priority Table Template (For Capstone Report)

| Priority | Finding ID & Title | Severity (CVSS) | Remediation Strategy | Recommended Action | Target Timeline |
| :---: | :--- | :---: | :--- | :--- | :--- |
| **P1** | `F1`: `vsftpd 2.3.4` Backdoor | 🔴 Critical (`9.8`) | Patching / Secure Config | Remove `vsftpd 2.3.4`; upgrade or switch to SFTP (SSH) | Immediate (24–48 hrs) |
| **P2** | `F2`: DVWA SQL Injection | 🔴 Critical (`9.8`/`8.8`) | Input Validation + Parameterization | Convert raw SQL strings to PDO Prepared Statements; migrate MD5 → Argon2id | Immediate (7 days) |
| **P3** | `F3`: Unrestricted File Upload | 🟠 High (`8.8`) | Input Validation + Secure Config | Allow-list extensions, verify magic bytes, disable PHP execution in `/uploads` | Urgent (7–14 days) |
| **P4** | `F4`: Linux SUID / `sudo` PrivEsc | 🟠 High (`7.8`) | Principle of Least Privilege | Remove SUID bit from `/usr/bin/find`; restrict `/etc/sudoers` | Urgent (14 days) |
| **P5** | `F5`: Stored & Reflected XSS | 🟡 Medium (`6.1`) | Output Encoding + Secure Config | Apply `htmlspecialchars()`, set `HttpOnly` cookies, deploy strict CSP | Planned (30 days) |

---

## 📦 5. The Complete VAPT Deliverable Package

A professional **VAPT Deliverable** is more than just a single PDF dump—it is a structured engagement handoff designed to help the client verify, fix, and re-verify their security posture:

1. **Final VAPT Report (PDF / DOCX):**
   - Contains Cover Page, 1-page Non-Technical Executive Summary, Scope & Methodology, All Technical Findings (with CVSS v3.1, PoC, Screenshots, Business Impact, Remediation, CVE/CWE), Risk Heat Map, Remediation Priority Table, and Conclusion.
2. **Evidence & Raw Artifacts Archive (Encrypted):**
   - Labelled screenshots, Nmap/Nessus export files (`.xml`/`.nessus`), and clean command logs stored under NDA encryption.
3. **Executive Readout / Walkthrough Call:**
   - A 30–60 minute briefing with leadership and engineering leads to walk through Critical/High findings, answer developer questions, and clarify reproduction steps.
4. **Re-Testing & Closure Letter (Attestation):**
   - After the client patches the findings (typically within 30–60 days), the pentester performs a **targeted re-test** of the remediated items and issues an updated **Clean / Verified Remediation Report** needed for compliance audits (PCI-DSS, ISO 27001, clients).

---

## ⚖️ 6. Professional Ethics, Responsible Disclosure & Bug Bounty Platforms

Technical skill without ethics turns a security practitioner into a liability or a criminal. Unit V anchors four non-negotiable pillars of professional ethics:

### 6.1 Never Testing Without Written Permission
- **Zero-Exception Rule:** Never run Nmap, Burp Intruder, SQLi payloads, or brute-force tools against *any* website, college server, Wi-Fi network, or API unless you hold **explicit signed written permission** (or it is inside an authorized Bug Bounty program's listed scope, or your own isolated virtual lab!).
- Even passive-looking automated scanners can trigger outages or violate the **IT Act 2000 (Sections 43 & 66)**.

### 6.2 Protecting Client Data
During an authorized VAPT, you inevitably encounter sensitive client secrets (database dumps, `/etc/shadow` hashes, customer PII, API keys, internal architecture diagrams). Ethical handling requires:
- **Minimize Collection:** Capture only the *minimum Proof of Concept* needed (e.g., `database(), version()`, or first 2–3 masked rows—never dump 100,000 real user records!).
- **Encrypt At Rest & In Transit:** Keep reports, screenshots, and credentials inside encrypted drives/containers; transmit reports only via encrypted portals or password-protected channels.
- **No Unnecessary Sharing:** Never upload client screenshots, hashes, or code snippets to public AI tools, public Pastebin, GitHub, or personal cloud drives.
- **Secure Destruction:** Permanently purge all client artifacts after the contractual retention window (e.g., 30 days post-closure).

### 6.3 The Responsible Disclosure (Coordinated Vulnerability Disclosure) Process
When a researcher legitimately discovers a previously unknown vulnerability (within an authorized program or vendor disclosure policy), they follow **Responsible (Coordinated) Disclosure**:

```mermaid
flowchart LR
    D1["1️⃣ Private Discovery &\nMinimal PoC Verification"] --> D2["2️⃣ Confidential Report to\nVendor Security Team\n(security@ / Bug Bounty)"]
    D2 --> D3["3️⃣ Vendor Acknowledges &\nDevelops Patch\n(Typical 30–90 Day Embargo)"]
    D3 --> D4["4️⃣ Patch Released &\nCVE Assigned"]
    D4 --> D5["5️⃣ Coordinated Public\nAdvisory / Disclosure"]
```

- **Why Coordinated Disclosure Matters:** Dropping a zero-day exploit publicly before a patch exists (**Full/Unresponsible Disclosure**) immediately hands criminals a weapon against millions of unpatched users. Giving the vendor a reasonable **remediation window (typically 90 days)** protects users first while still crediting the researcher.

### 6.4 Bug Bounty Platforms (`HackerOne`, `Bugcrowd`)
**Bug Bounty Platforms** connect organizations with independent ethical hackers legally and safely:

| Platform | How It Works | Why It Is Legal & Ethical |
| :--- | :--- | :--- |
| **HackerOne** | World's largest vulnerability coordination & bug bounty platform hosting programs for governments, tech giants, and enterprises | Every program publishes a strict **Scope** (allowed domains/apps), **Out-of-Scope list**, **Safe Harbor legal protection**, and severity-based monetary bounties |
| **Bugcrowd** | Crowdsourced security & managed bug bounty / VDP (Vulnerability Disclosure Program) platform | Provides structured triage, CVSS-aligned payout tiers (P1–P4), and clear authorization boundaries for testers |

> [!CAUTION]
> **Bug Bounty Scope Warning:** Having an account on HackerOne or Bugcrowd does **NOT** let you hack any company! You may test **only** assets explicitly listed **In-Scope** under an active program, obeying its specific rules (e.g., no automated scanners, no DoS, test accounts only).

---

## 🎓 7. Certification Pathways & Course Mapping

This MCA course builds the exact foundational knowledge required for four globally recognized cybersecurity certifications—spanning **entry-level** to **advanced hands-on offensive security**.

```mermaid
flowchart LR
    C1["1️⃣ CompTIA Security+\n(Entry / Foundational)\nConcepts, Governance, Risks"] --> C2["2️⃣ eJPT (INE / eLearnSecurity)\n(Beginner Hands-On)\nNmap, Metasploit, Basic Web"]
    C1 --> C3["3️⃣ CEH (EC-Council)\n(Broad Pentest Theory & Tools)\n5 Phases, Footprinting, OWASP"]
    C2 --> C4["4️⃣ OSCP (OffSec)\n(Advanced Hands-On)\nManual Exploits, PrivEsc, 24h Exam + Report"]
    C3 --> C4
```

### 7.1 Certification Profiles & How This Course Maps to Each

| Certification | Provider & Level | Exam Format | How Your MCA Course Content Maps Directly |
| :--- | :--- | :--- | :--- |
| **CompTIA Security+** | **CompTIA** *(Entry / Foundational)* | Multiple-choice + performance-based questions (90 mins) | **Unit I** (Threat actors, Governance, Kill Chain, Red/Blue teams), **Unit II** (CVSS, CVE, Vulnerability Assessment), **Unit IV** (OWASP concepts, cryptographic failures), **Unit V** (Remediation strategies, least privilege, ethics) |
| **CEH (Certified Ethical Hacker)** | **EC-Council** *(Intermediate Knowledge / Practical option)* | 125 MCQs (4 hrs) + optional *CEH Practical* lab | **Almost 1:1 Theory Alignment!** Covers **Unit I** (5 Phases, hacker types, laws), **Unit II** (Google Dorks, WHOIS, DNS, Nmap flags, `enum4linux`, SNMP, SMTP), **Unit III** (Metasploit, Password cracking), **Unit IV** (SQLi, XSS, CSRF, Session Hijacking) |
| **eJPT (Junior Penetration Tester)** | **INE / eLearnSecurity** *(Beginner Hands-On)* | **48-hour practical lab exam** (no MCQs — hack live VMs!) | **Directly matches Practicals 1–7!** Host discovery & **Nmap** (`Unit II`), **Metasploit & Meterpreter** (`Unit III`), **Linux/Windows PrivEsc**, **Hydra & John** (`Unit III`), and **Web App SQLi/XSS/Burp** (`Unit IV`) |
| **OSCP (OffSec Certified Professional)** | **OffSec** *(Advanced Hands-On)* | **23 hr 45 min grueling hands-on exam** + **24 hr professional pentest report** | Builds the core mindset needed for OSCP: **Manual exploitation without automated crutches** (`Unit IV` manual SQLi/Burp Repeater), **MSFvenom & multi/handler** (`Unit III`), **Linux SUID/GTFOBins & Windows unquoted paths/token impersonation** (`Unit III`), and **Complete VAPT Report writing** (`Unit V` & Capstone)! *(OSCP adds deeper Active Directory pivoting, buffer overflows, and minimal Metasploit limits)* |

> [!TIP]
> **Recommended Career Roadmap After This Course:**
> 1. Start with **CompTIA Security+** (if targeting SOC/general security roles) OR **eJPT** (if targeting hands-on Junior Pentester roles — your Practicals 1–8 already cover ~80% of eJPT!).
> 2. Use **CEH** if aiming for corporate/HR-filtered compliance roles.
> 3. Target **OSCP** after 6–12 months of extra lab practice (Hack The Box / TryHackMe / Proving Grounds) for senior offensive security roles.

### 7.2 Granular Unit-by-Unit Mapping to Certifications

| Course Unit | CompTIA Security+ | CEH (EC-Council) | eJPT (INE) | OSCP (OffSec) |
| :--- | :--- | :--- | :--- | :--- |
| **Unit I** *(Fundamentals, IT Act, RoE, Kill Chain, Red/Blue/Purple, PTES)* | Threat actors, governance, frameworks, team roles | Ethical hacking phases, legal concepts, methodologies | Engagement scoping & methodology basics | Professional pentest boundaries & reporting mindset |
| **Unit II** *(Google Dorks, WHOIS, DNS, Shodan, Nmap, Enumeration, Nessus, CVSS)* | Recon/scanning concepts, CVSS, false positives | Heavy overlap: footprinting, scanning, SMB/SNMP/SMTP enum | **Core exam skill:** Nmap, host/service discovery, SMB/web enum | Deep manual enumeration without relying on Nessus |
| **Unit III** *(Metasploit, MSFvenom, Meterpreter, Linux/Win PrivEsc, John/Hashcat/Hydra)* | Vulnerability exploitation & password security | System hacking, Metasploit basics, password cracking | **Core exam skill:** `msfconsole`, `multi/handler`, Hydra, John, basic PrivEsc | **Core exam skill:** `msfvenom`, manual Linux SUID/GTFOBins & Win PrivEsc |
| **Unit IV** *(OWASP Top 10, Burp Suite, DVWA SQLi/XSS/Upload/CSRF/Brute)* | Web vulnerability concepts & crypto controls | Web server/app hacking, SQLi, XSS, CSRF | **Core exam skill:** Burp Suite, manual SQLi, XSS, brute forcing | Manual web exploitation (SQLi, file upload RCE, bypassing filters) |
| **Unit V** *(VAPT Report, CVSS v3.1, Heat Map, Remediation, Ethics)* | Remediation controls, least privilege, ethics | Reporting & ethical disclosure | Assessment notes & remediation takeaways | **Mandatory 24-hr VAPT Report** with PoCs & screenshots |

---

## 🏆 7.5 Complete Capstone Model Reference (Copy-Ready Structure for `30 Marks`)

Use this complete end-to-end sample blueprint when building your **Weeks 11–13 Capstone VAPT Report** (remember: the Capstone requires a **minimum of 6 validated findings**):

```markdown
# VULNERABILITY ASSESSMENT & PENETRATION TESTING (VAPT) REPORT
**Target Environment:** Simulated Client Infrastructure (Metasploitable 2 & DVWA Portal — `192.168.56.102`)
**Prepared By:** [Your Name], Security Analyst (MCA Sem III)
**Assessment Date:** [Start Date] – [End Date]
**Report Version:** 1.0 (Final Deliverable)
**Classification:** CONFIDENTIAL — AUTHORIZED CLIENT DISTRIBUTION ONLY

---

## 1. Executive Summary (1 Page — Non-Technical)
Between [Start Date] and [End Date], an authorized Vulnerability Assessment and Penetration Test (VAPT) was conducted against the client's server and web portal (`192.168.56.102`) to evaluate resilience against real-world cyberattacks.

**Overall Risk Posture: CRITICAL**
Testing identified **6 confirmed security weaknesses** (**2 Critical, 2 High, 1 Medium, 1 Low**). Collectively, these flaws expose the organization to complete server takeover and unauthorized access to all stored user accounts and passwords. Specifically, an outdated file-transfer service allows an external attacker to seize full administrative control within seconds, while weaknesses in the web portal allow an attacker to extract the entire user database and execute unauthorized commands on the server.

**Key Summary Counts:**
- Critical: 2 | High: 2 | Medium: 1 | Low: 1

**Top 3 Immediate Recommendations for Leadership:**
1. **Decommission Backdoored & Legacy Services Immediately (Within 48 Hours):** Remove the compromised FTP service and replace cleartext protocols with encrypted alternatives.
2. **Fix Web Portal Database & Upload Flaws (Within 7 Days):** Update database queries so user input cannot alter database commands, upgrade legacy MD5 password storage to modern strong hashing, and restrict file uploads to safe non-executable image formats.
3. **Enforce Least Privilege & Regular Patching (Within 14–30 Days):** Remove excessive administrative permissions on system utilities and establish a recurring monthly vulnerability patching schedule.

---

## 2. Scope & Methodology
- **In-Scope Assets:** Host `192.168.56.102` (Network Services + Web Application `http://192.168.56.102/dvwa`)
- **Out-of-Scope:** Host-only hypervisor (`192.168.56.1`), Denial-of-Service (DoS) stress testing, social engineering.
- **Approach:** Grey-box assessment following the **5 Phases of Ethical Hacking**, **PTES**, and **OWASP Testing Guide v4.2**.
- **Tools Used:** Nmap, Nessus Essentials, `enum4linux`, Netcat, Metasploit Framework, Burp Suite Community Edition, John the Ripper, Hashcat, Hydra.

---

## 3. Technical Findings (Sample Entries — Include Minimum 6 Findings!)

### Finding F1: Backdoor Command Execution in `vsftpd 2.3.4`
- **Severity:** 🔴 Critical — **CVSS v3.1: 9.8** (`CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H`)
- **Affected System / Component:** `192.168.56.102:21/tcp` (`vsftpd 2.3.4`)
- **Vulnerability Description:** The running FTP daemon (`vsftpd 2.3.4`) contains a maliciously introduced supply-chain backdoor. Sending a username ending in `:)` triggers a listener on TCP port `6200` providing an unauthenticated `root` shell.
- **Proof of Concept / Evidence:** Executed `exploit/unix/ftp/vsftpd_234_backdoor` in `msfconsole` against `RHOSTS=192.168.56.102`; received interactive shell with `id` returning `uid=0(root)`. *(Insert Screenshot F1.1 & F1.2)*
- **Business Impact:** Immediate, unauthenticated full system compromise—allowing total data theft, credential harvesting (`/etc/shadow`), ransomware deployment, or internal network pivoting.
- **Remediation Recommendation:** Immediately stop and remove `vsftpd 2.3.4`, verify package cryptographic signatures, and migrate file transfers to **SFTP over SSH** (`22/tcp`) or a verified patched `vsftpd` release.
- **Reference:** `CVE-2011-2523`, `CWE-506` (Embedded Malicious Code)

### Finding F4: Stored Cross-Site Scripting (XSS) in DVWA Guestbook
- **Severity:** 🟡 Medium — **CVSS v3.1: 6.1** (`CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N`) *(or `5.4` when authentication `PR:L` is required)*
- **Affected System / Component:** `http://192.168.56.102/dvwa/vulnerabilities/xss_s/` (`mtxMessage` / `txtName`)
- **Vulnerability Description:** User-supplied guestbook entries are stored in MySQL and rendered directly into HTML responses without output encoding, causing arbitrary JavaScript to execute inside every visitor's browser.
- **Proof of Concept / Evidence:** Submitted `<script>alert(document.cookie)</script>`; observed JavaScript execution and exposed `PHPSESSID` cookie upon reloading the page in a separate browser session. *(Insert Screenshot F4.1)*
- **Business Impact:** Enables session hijacking (account takeover if cookies lack `HttpOnly`), credential phishing overlays, and unauthorized actions performed as victim administrators.
- **Remediation Recommendation:** Apply context-aware HTML output encoding (`htmlspecialchars($str, ENT_QUOTES, 'UTF-8')`), mark session cookies **`HttpOnly` + `SameSite=Lax`**, and deploy a strict **Content Security Policy (CSP)**.
- **Reference:** `CWE-79` (Improper Neutralization of Input During Web Page Generation)

---

## 4. Risk Heat Map & Remediation Priority Table
*(Insert Likelihood × Impact Risk Heat Map plotting F1–F6, followed by ordered P1–P6 Remediation Priority Table)*

## 5. Conclusion
Summarize current posture, reiterate that fixing P1/P2 findings immediately removes the majority of breach exposure, and recommend a **30-day verification re-test**.
```

---

## 📝 8. Exam Question Bank & Quick Revision Checklist

### 8.1 Short Questions (2–3 Marks Each)

1. **What must be included on the Cover Page and in the Executive Summary of a VAPT report?**
   - *Model Answer:* **Cover Page:** Tester name, date, target, scope, and classification (`Confidential`). **Executive Summary (1 page, non-technical):** What was assessed/found, overall risk rating, and top 3 prioritized recommendations for leadership.
2. **List all 8 required fields for every Technical Finding in a VAPT report.**
   - *Model Answer:* (1) Title, (2) Severity (CVSS v3.1 score + qualitative rating), (3) Affected System/Component, (4) Vulnerability Description, (5) Proof of Concept / Evidence (screenshot), (6) Business Impact, (7) Remediation Recommendation, (8) Reference (CVE/CWE).
3. **Why is Scope set to `Changed (S:C)` for Stored XSS in CVSS v3.1?**
   - *Model Answer:* Because the vulnerability exists in the **web application/server** (Vulnerable Component), while the malicious JavaScript executes inside the **victim's web browser** (Impacted Component)—crossing two distinct security boundaries.
4. **What is a Risk Heat Map?**
   - *Model Answer:* A visual 2D matrix plotting discovered vulnerabilities by **Likelihood (Y-axis)** against **Impact (X-axis)** so management can prioritize fixes across Critical, High, Medium, and Low risk zones at a glance.
5. **Contrast `eJPT` and `OSCP` with `CompTIA Security+`.**
   - *Model Answer:* **Security+** is an entry-level multiple-choice foundational security exam; **eJPT** is a beginner 100% hands-on 48-hour penetration testing lab exam; **OSCP** is an advanced 24-hour hands-on exploitation + 24-hour formal report exam.

---

### 8.2 Medium & Long Questions (5–10 Marks Each)

#### Q1. Calculate the CVSS v3.1 Base Score step-by-step for (a) a typical network-exploitable backdoor with no authentication and full C/I/A impact, and (b) a Stored XSS with low complexity, user interaction, and partial impact. Compare and justify their severity ratings. *(10 Marks)*
> **Solution Summary:**
> - **Backdoor (`CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H`):**
>   - `ISS = 1 - (0.44)^3 = 0.914816`
>   - `Impact = 6.42 × 0.914816 = 5.873119`
>   - `Exploitability = 8.22 × 0.85 × 0.77 × 0.85 × 0.85 = 3.887043`
>   - `BaseScore = Roundup(9.760162) = 9.8 (Critical)`
> - **Stored XSS (`CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N`):**
>   - `ISS = 1 - (0.78 × 0.78 × 1.0) = 0.3916`
>   - `Impact = 7.52 × (0.3916 - 0.029) - 3.25 × (0.3916 - 0.02)^15 ≈ 2.726751`
>   - `Exploitability = 8.22 × 0.85 × 0.77 × 0.85 × 0.62 = 2.835255`
>   - `BaseScore = Roundup(1.08 × (2.726751 + 2.835255)) = Roundup(6.006966) = 6.1 (Medium)` *(or `5.4 Medium` if `PR:L`)*
> - **Justification:** The backdoor requires zero credentials or user interaction and grants total CIA compromise (`9.8 Critical`), whereas Stored XSS requires a victim to visit the page (`UI:R`) and causes partial (`C:L/I:L/A:N`) browser-context compromise (`6.1 Medium`).

#### Q2. Describe the complete structure of a professional Penetration Test Report, including the 5 core Remediation Strategies and Risk Heat Map. *(10 Marks)*
> **Structure your answer cleanly:**
> - Cover Page → 1-page Non-Technical Executive Summary → Scope & Methodology → Technical Findings (all 8 fields) → Risk Heat Map (Likelihood × Impact) → Remediation Priority Table → Conclusion.
> - Detail all 5 Remediation Strategies (**Patching**, **Secure Configuration**, **Principle of Least Privilege**, **Input Validation**, **Output Encoding**) with concrete examples from the course.

#### Q3. Discuss Professional Ethics in Ethical Hacking—covering Responsible Disclosure, Bug Bounty platforms (HackerOne, Bugcrowd), written authorization, client data protection, and Certification Pathways. *(8–10 Marks)*
> **Structure your answer cleanly:**
> - Explain why testing without written authorization is illegal and unethical.
> - Detail client data protection (minimal PoC, encryption, zero public sharing, post-test purge).
> - Walk through the 5-step **Responsible Disclosure** timeline and **HackerOne / Bugcrowd** scoped bounty models.
> - Map **CompTIA Security+**, **CEH**, **eJPT**, and **OSCP** to Units I–V of this course.

---

### 8.3 ✅ Unit V Mastery Checklist
- [ ] I know every required section of a VAPT report (Cover Page, 1-page non-technical Executive Summary, Scope & Methodology, 8-field Technical Findings, Risk Heat Map, Remediation Priority Table, Conclusion).
- [ ] I can calculate CVSS v3.1 Base Scores from scratch (`ISS`, `Impact`, `Exploitability`, `Roundup`) for both **Backdoor (`9.8 Critical`)** and **Stored XSS (`6.1`/`5.4 Medium`)**, and justify the ratings.
- [ ] I can plot findings on a **Likelihood vs. Impact Risk Heat Map**.
- [ ] I can explain all **5 Remediation Strategies** (Patching, Secure Configuration, Principle of Least Privilege, Input Validation, Output Encoding).
- [ ] I understand **Responsible Disclosure**, **HackerOne/Bugcrowd**, **Written Authorization**, and **Client Data Protection**.
- [ ] I can map **Security+**, **CEH**, **eJPT**, and **OSCP** to this MCA course syllabus.
