@echo off
echo ========================================
echo Math Ranker APK Builder
echo ========================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Node.js is not installed!
    echo.
    echo Please install Node.js from: https://nodejs.org/
    echo Download the LTS version and install it.
    echo Then restart your computer and run this script again.
    echo.
    pause
    exit /b 1
)

echo [1/5] Node.js found! Version:
node --version
echo.

echo [2/5] Navigating to mobile app directory...
cd /d "%~dp0mobile-app"
echo.

echo [3/5] Installing dependencies (this may take a few minutes)...
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to install dependencies!
    pause
    exit /b 1
)
echo.

echo [4/5] Installing Expo CLI and EAS CLI globally...
call npm install -g expo-cli eas-cli
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to install Expo/EAS CLI!
    pause
    exit /b 1
)
echo.

echo [5/5] Ready to build APK!
echo.
echo ========================================
echo NEXT STEPS:
echo ========================================
echo.
echo 1. Login to Expo (create free account at expo.dev):
echo    eas login
echo.
echo 2. Build the APK:
echo    eas build --platform android --profile production
echo.
echo 3. Wait for build to complete (10-20 minutes)
echo.
echo 4. Download APK from the link provided
echo.
echo ========================================
echo.
echo Would you like to start the build now? (Y/N)
set /p choice=

if /i "%choice%"=="Y" (
    echo.
    echo Starting EAS login...
    call eas login
    echo.
    echo Starting APK build...
    call eas build --platform android --profile production
) else (
    echo.
    echo Build cancelled. Run this script again when ready!
)

echo.
pause
