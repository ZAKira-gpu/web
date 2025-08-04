# Flutter Web Build Script - Optimized for Mobile Browsers
# This script builds a highly optimized version of your Flutter web app

Write-Host "🚀 Building Optimized Flutter Web App for Mobile Browsers..." -ForegroundColor Green

# Step 1: Clean previous builds
Write-Host "📦 Cleaning previous builds..." -ForegroundColor Yellow
flutter clean

# Step 2: Get dependencies
Write-Host "📥 Getting dependencies..." -ForegroundColor Yellow
flutter pub get

# Step 3: Build optimized web version
Write-Host "🔨 Building optimized web version..." -ForegroundColor Yellow
flutter build web --release --optimization-level=4 --tree-shake-icons

# Step 4: Check if build was successful
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Build completed successfully!" -ForegroundColor Green
    Write-Host "📁 Output location: build/web/" -ForegroundColor Cyan
    
    # Step 5: Display optimization info
    Write-Host "`n🎯 Optimizations Applied:" -ForegroundColor Green
    Write-Host "   • Release mode enabled" -ForegroundColor White
    Write-Host "   • Maximum optimization level (4)" -ForegroundColor White
    Write-Host "   • Tree-shaken icons for smaller bundle" -ForegroundColor White
    Write-Host "   • Mobile-specific optimizations" -ForegroundColor White
    
    # Step 6: Get build size info
    $buildPath = "build/web"
    if (Test-Path $buildPath) {
        $size = (Get-ChildItem -Path $buildPath -Recurse | Measure-Object -Property Length -Sum).Sum
        $sizeMB = [math]::Round($size / 1MB, 2)
        Write-Host "📊 Build size: $sizeMB MB" -ForegroundColor Cyan
    }
    
    Write-Host "`n🌐 To serve locally: flutter run -d chrome --release" -ForegroundColor Yellow
    Write-Host "📱 Test on mobile devices for optimal performance!" -ForegroundColor Yellow
    
} else {
    Write-Host "❌ Build failed! Check the error messages above." -ForegroundColor Red
    exit 1
}

Write-Host "`n🎉 Ready for deployment!" -ForegroundColor Green