
# Northstar Professional Services Inc.
# Phase 8 - PowerShell Automation
# Script: Client System Health Report

$ReportFolder = "C:\Northstar-Reports"

if (!(Test-Path $ReportFolder)) {
    New-Item -Path $ReportFolder -ItemType Directory -Force | Out-Null
}

$Computer = Get-CimInstance Win32_ComputerSystem
$OS = Get-CimInstance Win32_OperatingSystem
$Processor = Get-CimInstance Win32_Processor
$Disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"

$Report = [PSCustomObject]@{
    ComputerName = $Computer.Name
    Domain = $Computer.Domain
    Manufacturer = $Computer.Manufacturer
    Model = $Computer.Model
    OperatingSystem = $OS.Caption
    OSVersion = $OS.Version
    LastBootTime = $OS.LastBootUpTime
    TotalRAM_GB = [math]::Round($Computer.TotalPhysicalMemory / 1GB, 2)
    Processor = $Processor.Name
    CDriveTotal_GB = [math]::Round($Disk.Size / 1GB, 2)
    CDriveFree_GB = [math]::Round($Disk.FreeSpace / 1GB, 2)
    ReportGenerated = Get-Date
}

$ReportPath = Join-Path $ReportFolder "Client-System-Health-Report.txt"

$Report | Format-List | Out-File -FilePath $ReportPath -Encoding UTF8

Write-Host "System Health Report generated successfully!" -ForegroundColor Green
Write-Host "Report Location: $ReportPath" -ForegroundColor Cyan

$Report | Format-List
