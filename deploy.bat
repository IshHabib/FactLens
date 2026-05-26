@echo off
echo ============================================================
echo  FactLens - Firebase Deployment Script
echo ============================================================
echo.
echo Step 1: Logging into Firebase (browser will open)...
firebase login
echo.
echo Step 2: Creating Firebase project...
echo  - Go to https://console.firebase.google.com
echo  - Click "Add project"
echo  - Name it: factlens-app (or anything you like)
echo  - Enable Google Analytics: optional
echo  - Click Create
echo.
set /p PROJECT_ID="Enter your Firebase Project ID (from console.firebase.google.com): "
echo.
echo Step 3: Setting Firebase project...
firebase use %PROJECT_ID%
echo.
echo Step 4: Upgrading to Blaze plan (required for Cloud Functions with external APIs)
echo  - Go to: https://console.firebase.google.com/project/%PROJECT_ID%/usage/details
echo  - Click "Modify plan" and select Blaze (pay-as-you-go)
echo  - Note: Small usage stays within free tier limits
echo.
pause
echo.
echo Step 5: Setting Gemini API Key as Firebase Secret...
firebase functions:secrets:set GEMINI_API_KEY
echo  (When prompted, paste: AIzaSyB6BKrsNKU6PwcOyZhhlcrYZ6bRauAbf44)
echo.
echo Step 6: Building frontend...
npm run build
echo.
echo Step 7: Deploying to Firebase (hosting + functions)...
firebase deploy
echo.
echo ============================================================
echo  DONE! Your app is live at:
echo  https://%PROJECT_ID%.web.app
echo ============================================================
pause
