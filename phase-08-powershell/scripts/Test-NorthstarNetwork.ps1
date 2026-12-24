# Northstar Professional Services Inc.
# Phase 8 - PowerShell Automation
# Script: Network Diagnostics

$ReportFolder = "C:\Northstar-Reports"

if (!(Test-Path $ReportFolder)) {
    New-Item -Path $ReportFolder -ItemType Directory -Force | Out-Null
}

$DCIP = "192.168.100.10"

Write-Host "`nNORTHSTAR NETWORK DIAGNOSTICS" -ForegroundColor Cyan

$NetworkInfo = Get-NetIPConfiguration |
    Where-Object { $_.IPv4Address.IPAddress -eq "192.168.100.1" }

$DNSResult = Resolve-DnsName "northstar.local" -Server $DCIP -ErrorAction SilentlyContinue

$Ports = 53, 88, 389, 445

$PortResults = foreach ($Port in $Ports) {
    $Test = Test-NetConnection $DCIP -Port $Port -WarningAction SilentlyContinue

    [PSCustomObject]@{
        Server = $DCIP
        Port = $Port
        Status = if ($Test.TcpTestSucceeded) { "Open" } else { "Not Reachable" }
    }
}

$Report = [PSCustomObject]@{
    ComputerName = $env:COMPUTERNAME
    Date = Get-Date
    LabAdapterFound = [bool]$NetworkInfo
    LabIP = "192.168.100.1"
    DomainController = $DCIP
    DNSResolution = [bool]$DNSResult
    PortTests = $PortResults
}

$Report | Format-List | Out-File "$ReportFolder\Northstar-Network-Diagnostics.txt"

Write-Host "`nNetwork diagnostics completed!" -ForegroundColor Green
$Report | Format-List
$PortResults | Format-Table -AutoSize