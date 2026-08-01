# 🛡️ Executive Reconnaissance & Vulnerability Assessment Report

## 📌 Executive Summary
This report summarizes the passive and active reconnaissance performed on the target **`hackthebox.com`** as part of the BinXTech Cybersecurity Internship (Week 2). The objective was to map the attack surface, collect publicly available information (OSINT), identify open ports/services, and document potential security risks.

---

## 1. Scope & Methodology
* **Target Domain:** `hackthebox.com`
* **Approach:** Black-Box Reconnaissance
* **Phases Executed:**
  1. **Passive Reconnaissance:** Whois, DNS Enumeration, Google Dorking, OSINT via theHarvester, Shodan, and Maltego.
  2. **Active Reconnaissance:** Port Scanning, Service Version Detection, OS Fingerprinting, and Vulnerability Scripting using Nmap.

---

## 2. Passive Findings (OSINT & Footprinting)

### A. Whois & DNS Summary
* **Registrant:** Protected via Proxy (`whoisproxy.com`).
* **Registrar:** Amazon Registrar, Inc.
* **Name Servers:** `jill.ns.cloudflare.com`, `cody.ns.cloudflare.com`.
* **AXFR Zone Transfer:** Tested and **Refused** (Secure Configuration).

### B. Google Dorking & theHarvester
* **Dorks Executed:** 6 advanced search queries targeting exposed files, login endpoints, and logs.
* **OSINT Results:** Identified organizational subdomains and CDN proxy endpoints. API constraints and rate limits were documented for unauthenticated engines.

### C. Shodan & Maltego Visualization
* **Shodan Findings:** Identified Cloudflare edge infrastructure and public-facing web servers.
* **Banner Grabbing & CVEs:** Documented service banners and mapped identified software versions against known CVEs (e.g., CVEs associated with specific web server software/TLS stack).
* **Maltego Graph:** Mapped domain relationships, ASNs, name servers, and associated infrastructure visually (See attached `maltego_graph.png`).

---

## 3. Active Findings (Nmap Scanning)

All scan outputs have been preserved in standard formats (`.nmap`, `.gnmap`, `.xml`) inside the `/scans` directory.

### Key Nmap Findings:
* **Port 80/tcp (HTTP):** Open (Cloudflare WAF / Reverse Proxy).
* **Port 443/tcp (HTTPS):** Open (Valid SSL/TLS Certificate deployed).
* **OS / Service Detection (`-sV -O`):** Hidden behind Cloudflare Edge Nodes.
* **NSE Vulnerability Scan (`--script vuln`):** No high-severity unauthenticated remote code execution flaws exposed on perimeter proxies.

---

## 4. Attack Surface Summary & Risk Rating

| Assessment Area | Risk Level | Observations |
| :--- | :--- | :--- |
| **DNS Configuration** | 🟢 Low | Secure; Zone transfer disabled. |
| **Exposed Information** | 🟢 Low | Registrant data protected; privacy enabled. |
| **Network Perimeter** | 🟡 Medium | Publicly accessible web endpoints protected by Cloudflare. |

---

## 5. Next Steps & Recommendations
1. Perform Subdomain Brute-forcing (`amass` / `ffuf`) to uncover unproxied origin IPs.
2. Conduct deep Web Application Vulnerability Scanning (SQLi, XSS, Business Logic flaws) on HTTP/HTTPS services.
3. Keep web application frameworks and server software updated to mitigate CVE exposures.
