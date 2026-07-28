@echo off
echo ========================================
echo  REBUILDING APP WITH GPS PERMISSIONS
echo ========================================
echo.
echo This will:
echo 1. Clean build cache
echo 2. Rebuild with new AndroidManifest permissions
echo 3. Run the app
echo.
pause

echo.
echo [1/3] Cleaning build cache...
call flutter clean

echo.
echo [2/3] Getting dependencies...
call flutter pub get

echo.
echo [3/3] Building and running app...
call flutter run

echo.
echo ========================================
echo  DONE!
echo ========================================
echo.
echo After app starts:
echo 1. Click "Start Visit" button
echo 2. Grant location permission when prompted
echo 3. Check console for GPS coordinates
echo.
pause
