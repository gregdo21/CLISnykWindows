# Measure the execution time of "snyk code test"
Write-Host "Running: snyk code test..."

# Start timer
$start = Get-Date

# Execute snyk and capture output + exit code
$processInfo = New-Object System.Diagnostics.ProcessStartInfo
$processInfo.FileName = "snyk"
$processInfo.Arguments = "code test"
$processInfo.RedirectStandardOutput = $true
$processInfo.RedirectStandardError = $true
$processInfo.UseShellExecute = $false
$processInfo.CreateNoWindow = $true

$process = New-Object System.Diagnostics.Process
$process.StartInfo = $processInfo

# Start process
$process.Start() | Out-Null

# Capture output as it arrives
$output = $process.StandardOutput.ReadToEnd()
$errorOutput = $process.StandardError.ReadToEnd()

# Wait for completion
$process.WaitForExit()

# Stop timer
$end = Get-Date
$duration = $end - $start

# Show CLI output
Write-Host "`n===== SNYK OUTPUT =====" -ForegroundColor Cyan
Write-Host $output

if ($errorOutput) {
    Write-Host "`n===== SNYK ERRORS =====" -ForegroundColor Yellow
    Write-Host $errorOutput
}

# Show performance time
Write-Host "`n===== EXECUTION TIME =====" -ForegroundColor Green
Write-Host ("Total time: {0}s" -f [Math]::Round($duration.TotalSeconds, 2))
