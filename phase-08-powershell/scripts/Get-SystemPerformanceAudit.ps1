# Northstar Professional Services Inc.
# Phase 8 - PowerShell Automation
# Script: System Performance Audit

$ReportFolder = "C:\Northstar-Reports"

if (!(Test-Path $ReportFolder)) {
    New-Item -Path $ReportFolder -ItemType Directory -Force | Out-Null
}

$OS = Get-CimInstance Win32_OperatingSystem
$CPU = Get-CimInstance Win32_Processor
$Computer = Get-CimInstance Win32_ComputerSystem

$StartupApps = Get-CimInstance Win32_StartupCommand |
    Select-Object Name, Command, Location, User

$TopProcesses = Get-Process |
    Sort-Object WorkingSet64 -Descending |
    Select-Object -First 10 Name, Id,
        @{Name="Memory_MB";Expression={[math]::Round($_.WorkingSet64 / 1MB, 2)}}

$MemoryUsed = [math]::Round(
    ($Computer.TotalPhysicalMemory - ($OS.FreePhysicalMemory * 1KB)) / 1GB, 2
)

$MemoryTotal = [math]::Round($Computer.TotalPhysicalMemory / 1GB, 2)

$Report = [PSCustomObject]@{
    ComputerName = $Computer.Name
    AuditDate = Get-Date
    OperatingSystem = $OS.Caption
    LastBootTime = $OS.LastBootUpTime
    CPU = $CPU.Name
    TotalRAM_GB = $MemoryTotal
    UsedRAM_GB = $MemoryUsed
    FreeRAM_GB = [math]::Round($OS.FreePhysicalMemory / 1MB, 2)
    StartupApplicationCount = @($StartupApps).Count
}

$ReportPath = Join-Path $ReportFolder "System-Performance-Audit.txt"

"===== SYSTEM PERFORMANCE AUDIT =====" | Out-File $ReportPath
$Report | Format-List | Out-File $ReportPath -Append

"`n===== STARTUP APPLICATIONS =====" | Out-File $ReportPath -Append
$StartupApps | Format-Table -AutoSize | Out-File $ReportPath -Append -Width 250

"`n===== TOP 10 MEMORY USING PROCESSES =====" | Out-File $ReportPath -Append
$TopProcesses | Format-Table -AutoSize | Out-File $ReportPath -Append

Write-Host "System Performance Audit completed successfully!" -ForegroundColor Green
Write-Host "Report Location: $ReportPath" -ForegroundColor Cyan

$Report | Format-List
$TopProcesses | Format-Table -AutoSize