@echo off
echo ========================================
echo Math Ranker - APK Builder (Final Step)
echo ========================================
echo.
echo All tools are installed! Now you just need to:
echo.
echo 1. Login to Expo (create FREE account at expo.dev)
echo 2. Build the APK
echo.
pause
echo.
echo ========================================
echo Step 1: Login to Expo
echo ========================================
echo.
cd /d "%~dp0mobile-app"
call eas login
echo.
echo ========================================
echo Step 2: Build APK
echo ========================================
echo.
echo Starting APK build (takes 15-20 minutes)...
echo.
call eas build --platform android --profile production
echo.
echo ========================================
echo BUILD COMPLETE!
echo ========================================
echo.
echo Download your APK from:
echo https://expo.dev/accounts/[your-username]/projects/ganita-prakash/builds
echo.
echo Or check the link shown above!
echo.
pause
