# Check Available Disk Space 

Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
Select-Object DeviceID,
@{Name="Total Size (GB)";Expression={[math]::Round($_.Size / 1GB, 2)}},
@{Name="Free Space (GB)";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}}
