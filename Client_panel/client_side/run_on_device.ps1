# Script to run Flutter app on connected Android device
Write-Host "=== Waiting for Android Device ==="
Write-Host ""

$adbPath = "C:\Users\Asif\AppData\Local\Android\sdk\platform-tools\adb.exe"
$maxAttempts = 30
$found = $false

for ($i = 1; $i -le $maxAttempts; $i++) {
    Start-Sleep -Seconds 2
    $result = & $adbPath devices 2>&1 | Out-String
    
    if ($result -match "device\s+$" -and $result -notmatch "unauthorized" -and $result -notmatch "offline") {
        Write-Host "`n*** DEVICE DETECTED! ***"
        Write-Host "Running Flutter app..."
        $found = $true
        flutter run -d android
        break
    }
    
    if ($result -match "unauthorized") {
        Write-Host "Device found but UNAUTHORIZED!"
        Write-Host "Please accept the USB debugging prompt on your phone."
        Start-Sleep -Seconds 5
        continue
    }
    
    if ($i % 5 -eq 0) {
        Write-Host "Still checking... ($i/$maxAttempts attempts)"
        Write-Host "Please ensure:"
        Write-Host "  - USB Debugging is enabled"
        Write-Host "  - USB mode is set to 'File Transfer'"
        Write-Host "  - You've accepted the authorization prompt"
        Write-Host ""
    }
}

if (-not $found) {
    Write-Host "`nDevice not detected after $maxAttempts attempts."
    Write-Host "Please verify:"
    Write-Host "  1. USB Debugging is enabled in Developer Options"
    Write-Host "  2. USB cable is connected"
    Write-Host "  3. USB mode is 'File Transfer' or 'MTP'"
    Write-Host "  4. You've accepted the USB debugging authorization"
    Write-Host ""
    Write-Host "Then run this script again: .\run_on_device.ps1"
}





