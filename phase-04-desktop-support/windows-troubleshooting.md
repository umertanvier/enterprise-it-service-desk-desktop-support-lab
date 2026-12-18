# Windows Troubleshooting

## 1. Disk Cleanup

**Objective:** Remove unnecessary files and free up disk space on a Windows 11 workstation.

**Tool:** Disk Cleanup (`cleanmgr`)

**Procedure:**
1. Opened the Run dialog using `Windows + R`.
2. Executed `cleanmgr`.
3. Selected the C: drive.
4. Reviewed the available cleanup categories.
5. Selected the cleanup options.
6. Clicked Clean up files to complete the cleanup.

**Evidence:**
- `disk-cleanup-before.png`

## 2. System File Checker (SFC)

**Objective:** Scan Windows protected system files for corruption and attempt repairs when required.

**Tool:** Command Prompt (Run as administrator)

**Command:**

```cmd
sfc /scannow
```

**Procedure:**
1. Opened Command Prompt with administrator privileges.
2. Executed `sfc /scannow`.
3. Allowed Windows to complete the system file scan.
4. Reviewed the final scan message.

**Evidence:**
- `system-file-checker-sfc.png`

## Why These Tools Matter

- Disk Cleanup helps remove unnecessary files and recover storage space.
- System File Checker detects integrity issues in protected Windows system files and attempts to repair them.

## Outcome

Performed disk cleanup and Windows system file integrity checking as part of routine desktop support troubleshooting.
