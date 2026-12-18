# Software Installation & Printer Support

## 1. Software Installation – 7-Zip

**Objective:** Install third-party software on a domain-joined Windows 11 workstation.

**Environment:**
- Device: Northstar-Client01
- Operating System: Windows 11 Pro 26H2
- Software: 7-Zip

**Procedure:**
1. Downloaded the 7-Zip installer on the client workstation.
2. Started the installation process.
3. Windows UAC requested administrator credentials.
4. Used the domain Administrator account to authorize installation.
5. Successfully completed the installation.

**Evidence:** `7zip-installed.png`

## 2. Printer Support – Print Spooler

**Objective:** Simulate troubleshooting of a Windows printing service.

**Procedure:**
1. Opened the Services management console using `services.msc`.
2. Located the Print Spooler service.
3. Stopped the service.
4. Started the service again.
5. Confirmed that the service was running.

**Purpose:**

The Print Spooler service manages print jobs and communication with printers. Restarting it can help resolve common printing issues.

**Evidence:** `print-spooler-running.png`

## Outcome

Successfully completed a software installation and a basic Windows printing-service troubleshooting task using administrative access.
