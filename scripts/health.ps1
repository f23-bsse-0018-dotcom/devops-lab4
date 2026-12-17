param(
    [int]$Threshold = 80
)
$ErrorActionPreference = "Stop"

$Drive = Get-PSDrive C
$UsedPercent = [math]::Round(($Drive.Used / ($Drive.Used + $Drive.Free)) * 100)
Write-Host "Disk usage: ${UsedPercent}%"

if ($UsedPercent -gt $Threshold) {
    Write-Host "WARNING: disk usage above ${Threshold}%"
    exit 1
} else {
    Write-Host "OK: disk usage is fine"
    exit 0
}
