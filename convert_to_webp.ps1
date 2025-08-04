Write-Host "Converting PNG images to WebP for better performance..." -ForegroundColor Green
Write-Host ""

# Check if WebP tools are installed
$cwebpPath = ".\webp_tools\cwebp.exe"
if (!(Test-Path $cwebpPath)) {
    Write-Host "WebP tools not found. Please run install_webp_tools.ps1 first." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Create WebP assets directory
$webpAssetsDir = ".\assets_webp"
if (!(Test-Path $webpAssetsDir)) {
    New-Item -ItemType Directory -Path $webpAssetsDir
    Write-Host "Created WebP assets directory: $webpAssetsDir" -ForegroundColor Yellow
}

# Get all PNG files in assets directory
$pngFiles = Get-ChildItem -Path ".\assets" -Filter "*.png" -Recurse

if ($pngFiles.Count -eq 0) {
    Write-Host "No PNG files found in assets directory." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 0
}

Write-Host "Found $($pngFiles.Count) PNG files to convert:" -ForegroundColor Cyan
$pngFiles | ForEach-Object { Write-Host "  - $($_.Name)" -ForegroundColor White }

Write-Host ""
Write-Host "Converting to WebP..." -ForegroundColor Yellow

$convertedCount = 0
foreach ($pngFile in $pngFiles) {
    $webpFileName = [System.IO.Path]::GetFileNameWithoutExtension($pngFile.Name) + ".webp"
    $webpPath = Join-Path $webpAssetsDir $webpFileName
    
    Write-Host "Converting: $($pngFile.Name) -> $webpFileName" -ForegroundColor White
    
    # Convert with quality 85 (good balance between quality and size)
    & $cwebpPath -q 85 $pngFile.FullName -o $webpPath
    
    if (Test-Path $webpPath) {
        $convertedCount++
        
        # Show file size comparison
        $pngSize = (Get-Item $pngFile.FullName).Length
        $webpSize = (Get-Item $webpPath).Length
        $reduction = [math]::Round((($pngSize - $webpSize) / $pngSize) * 100, 1)
        
        Write-Host "  ✓ Size reduced by $reduction% ($pngSize bytes -> $webpSize bytes)" -ForegroundColor Green
    } else {
        Write-Host "  ✗ Failed to convert $($pngFile.Name)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Conversion completed!" -ForegroundColor Green
Write-Host "Converted $convertedCount out of $($pngFiles.Count) files" -ForegroundColor Cyan
Write-Host "WebP files saved to: $webpAssetsDir" -ForegroundColor Yellow

Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Update your pubspec.yaml to include WebP assets" -ForegroundColor White
Write-Host "2. Replace PNG references with WebP in your code" -ForegroundColor White
Write-Host "3. Test the performance improvement" -ForegroundColor White

Write-Host ""
Read-Host "Press Enter to continue"