$ErrorActionPreference = "Stop"
$Src = "$HOME\devops-lab4\data"
$Dest = "$HOME\devops-lab4\backup"
$Stamp = Get-Date -Format "yyyy-MM-dd_HHmm"

New-Item -ItemType Directory -Path $Dest -Force | Out-Null
Compress-Archive -Path "$Src\*" -DestinationPath "$Dest\data_$Stamp.zip" -Force
"$(Get-Date) backup created: data_$Stamp.zip" | Add-Content "$Dest\backup.log"
Write-Host "Backup complete"
