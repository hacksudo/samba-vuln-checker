
# 🛡️ Samba (SMB) Vulnerability Checker

### A safe, non-exploit Bash tool to detect SMB/Samba risks & known CVEs

---

## 📘 Overview

The **SMB Vulnerability Checker** is a lightweight and safe Bash script designed to detect:

* Samba service presence and version
* User membership in the **sambashare** group
* Known CVEs affecting that Samba version
* SMB port exposure (0.0.0.0:445 = public risk)
* Anonymous guest access in smb.conf
* Dangerous writable share configurations
* Color-coded vulnerability reporting

This tool is ideal for:

* VAPT (Vulnerability Assessment & Penetration Testing)
* Linux hardening
* Internal security audits
* CTF labs & cybersecurity training

The script is **100% safe** — it **performs detection only** and **never exploits** anything.

---

## ✨ Features

| Feature                       | Description                               |
| ----------------------------- | ----------------------------------------- |
| 🔎 Detects Samba installation | Identifies whether Samba is installed     |
| 🔎 Detects Samba version      | Used for CVE mapping                      |
| 🧨 CVE detection              | Flags vulnerable versions                 |
| 🧍 sambashare check           | Checks if user has risky Samba privileges |
| 🌐 Port exposure scan         | Warns if SMB is exposed to the internet   |
| ⚙️ Config audit               | Detects insecure guest or writable shares |
| 🎨 Color-coded output         | Red = vulnerable, Green = safe            |
| 💼 VAPT-ready                 | Safe for corporate testing                |

---

## 📦 Installation

Clone the repository:

```bash
git clone https://github.com/yourname/samba-vuln-checker.git
cd samba-vuln-checker
```

---

## ▶️ Usage

Give execution permission:

```bash
chmod +x samba_check.sh
```

Run the scanner:

```bash
./samba_check.sh
```

---

## 🧪 Example Output

```
========================================
        SAMBA Vulnerability Check
========================================

[*] Checking sambashare group membership...
[ VULNERABLE ] User is in sambashare group.
Impact: Samba administrators can manage writable shares.
Relevant CVEs:
 - CVE-2021-44142
 - CVE-2017-7494

[*] Checking Samba version...
Samba Version: 4.13.1
[VULNERABLE] Affected by CVE-2021-44142 (RCE vulnerability)

[*] Checking if port 445 is exposed...
[VULNERABLE] Samba exposed on 0.0.0.0:445 (public risk)

[*] Checking smb.conf for weak configurations...
[VULNERABLE] guest ok = yes (anonymous access enabled)
[WARNING] Writable share found (check CVE-2017-7494)

========================================
              SCAN COMPLETE
========================================
```


---

## 🧩 CVE Reference Table

### 🔥 Major Samba CVEs Covered

| CVE                | Description                     | Affected Versions    |
| ------------------ | ------------------------------- | -------------------- |
| **CVE-2021-44142** | vfs_fruit RCE (write + execute) | < 4.13.17 / < 4.16.2 |
| **CVE-2017-7494**  | Upload shared library → RCE     | 3.5+                 |
| **CVE-2020-1472**  | Netlogon privilege escalation   | Domain controllers   |
| **CVE-2018-14629** | Symlink race attack             | Multiple             |
| **CVE-2018-16841** | SMBv1 memory corruption         | Older versions       |

---

## 📂 Project Structure

```
samba-vuln-checker/
│
├── samba_check.sh            # Main scanning script
└── README.md                 # Documentation
```

---

## 🤝 Contributing

You can contribute by adding:

* More CVE checks
* Config auditing improvements
* JSON/HTML output support
* Multi-distro support

Pull requests are welcome!

---

## 📜 License

This project is licensed under the **MIT License**.

---

## ⚠️ Disclaimer

This tool performs **only SAFE detection**.
It **does not** exploit vulnerabilities or alter system files.

Use only on systems you own or are authorized to test.

---

## ⭐ Support

If this tool helped you, please give it a **⭐ Star on GitHub**!
