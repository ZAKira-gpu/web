@echo off
echo Building Flutter Web with Mobile Performance Optimizations...
echo.

echo Cleaning previous build...
flutter clean

echo Getting dependencies...
flutter pub get

echo Building with maximum optimization for better mobile performance...
flutter build web --release --optimization-level=4

echo.
echo Build completed! 
echo.
echo Performance optimizations applied:
echo - Maximum optimization level (4)
echo - Release mode
echo - Tree-shaken font assets
echo - Optimized animations for mobile
echo.
echo Your optimized build is in: build/web/
echo.
pause