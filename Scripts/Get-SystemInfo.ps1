#Windows System Information Script

Write-Host "===== SYSTEM INFORMATION =====" -ForegroundColor Cyan

$Computer = Get-CimInstance Win32_ComputerSystem
$OS = Get-CimInstance Win32_OperatingSystem
$Processor = Get-CimInstance Win32_Processor

Write-Host "Computer Name: $($Computer.Name)"
Write-Host "Manufacturer: $($Computer.Maufacturer)"
Write-Host "Model: $($Computer.Model)"
Write-Host "Operating System: $($OS.Caption)"
Write-Host "OS Version: $($OS.Version)"
Write-Host "Processor: $($Processor.Name)"
Write-Host "RAM: $([math]::Round($Computer.TotalPhysicalMemory / 1GB, 2)) GB"

Write-Host "===== INFORMATION COLLECTED =====" -ForegroundColor Green
