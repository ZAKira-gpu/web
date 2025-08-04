Write-Host "Installing WebP Tools for Windows..." -ForegroundColor Green
Write-Host ""

# Create tools directory
$toolsDir = ".\webp_tools"
if (!(Test-Path $toolsDir)) {
    New-Item -ItemType Directory -Path $toolsDir
    Write-Host "Created tools directory: $toolsDir" -ForegroundColor Yellow
}

# Download WebP tools
$webpUrl = "https://storage.googleapis.com/downloads.webmproject.org/releases/webp/libwebp-1.3.2-windows-x64.zip"
$zipPath = "$toolsDir\webp.zip"

Write-Host "Downloading WebP tools..." -ForegroundColor Yellow
Invoke-WebRequest -Uri $webpUrl -OutFile $zipPath

# Extract the zip file
Write-Host "Extracting WebP tools..." -ForegroundColor Yellow
Expand-Archive -Path $zipPath -DestinationPath $toolsDir -Force

# Move the executables to the tools directory
$extractedDir = Get-ChildItem -Path $toolsDir -Directory | Where-Object { $_.Name -like "*libwebp*" } | Select-Object -First 1
if ($extractedDir) {
    Copy-Item "$($extractedDir.FullName)\bin\cwebp.exe" $toolsDir -Force
    Copy-Item "$($extractedDir.FullName)\bin\dwebp.exe" $toolsDir -Force
    Remove-Item $extractedDir.FullName -Recurse -Force
}

# Clean up zip file
Remove-Item $zipPath -Force

Write-Host ""
Write-Host "WebP tools installed successfully!" -ForegroundColor Green
Write-Host "Location: $toolsDir" -ForegroundColor Cyan
Write-Host ""
Write-Host "To convert your images, run:" -ForegroundColor Yellow
Write-Host ".\convert_to_webp.ps1" -ForegroundColor White
Write-Host ""
Read-Host "Press Enter to continue"