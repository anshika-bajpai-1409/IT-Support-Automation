# Basic Network Connectivity Test

$Targets = @(
    "8.8.8.8",
    "google.com"
)
foreach ($Target in $Targets) {
    Write-Host "Testing connection to $Target"
    if (Test-Connection -ComputerName $Target -Count 2 -Quiet) {
        Write-Host "$Target is reachable" -ForegroundColor Green
    }
    else {
        Write-Host "$Target is not reachable" -ForegroundColor Red
    }
}
