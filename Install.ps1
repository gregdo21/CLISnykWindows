#!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! Run this script as Administrator as it affects the system PATH to add Snyk CLI !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
# Create the destination folder
$destDir = "C:\Tools\Snyk"
if (-not (Test-Path $destDir)) {
    New-Item -ItemType Directory -Path $destDir | Out-Null
}

# Final path for the binary
$exePath = "$destDir\snyk.exe"

# Download the executable
Invoke-WebRequest -Uri "https://downloads.snyk.io/cli/stable/snyk-win.exe" -OutFile $exePath

# Check if PATH already contains the folder
$systemPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
if ($systemPath -notlike "*$destDir*") {
    # Add the folder to the system PATH
    $newPath = $systemPath + ";" + $destDir
    [Environment]::SetEnvironmentVariable("Path", $newPath, "Machine")
}

Write-Host "Installation completed. Restart your terminal for the PATH changes to take effect."
