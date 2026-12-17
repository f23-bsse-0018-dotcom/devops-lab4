param(
    [string]$Name = "Student"
)
$Today = Get-Date -Format "yyyy-MM-dd"
Write-Host "Hello, $Name! Today is $Today."

foreach ($f in Get-ChildItem "data\*.txt") {
    Write-Host "Found file: $($f.FullName)"
}
