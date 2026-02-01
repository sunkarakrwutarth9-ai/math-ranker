@echo off
echo ========================================
echo Math Ranker - COMPLETE APK Builder
echo ========================================
echo.
echo This script will build your APK automatically!
echo.

REM Check Node.js
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Node.js not found!
    echo Please restart your computer first!
    pause
    exit /b 1
)

echo [1/6] Node.js detected! Version:
node --version
npm --version
echo.

echo [2/6] Installing dependencies...
cd /d "%~dp0mobile-app"
call npm install
echo.

echo [3/6] Installing Expo CLI globally...
call npm install -g expo-cli eas-cli
echo.

echo [4/6] Logging into Expo...
echo.
echo IMPORTANT: You need a FREE Expo account!
echo Create one at: https://expo.dev/signup
echo.
call eas login
echo.

echo [5/6] Building APK (this takes 15-20 minutes)...
call eas build --platform android --profile production --non-interactive
echo.

echo [6/6] Build complete!
echo.
echo ========================================
echo DOWNLOAD YOUR APK:
echo ========================================
echo.
echo Go to: https://expo.dev/accounts/[your-username]/projects/ganita-prakash/builds
echo Download the APK file!
echo.
pause
