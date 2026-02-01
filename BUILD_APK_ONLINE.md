# Math Ranker - Direct APK Build Instructions

## 🎯 EASIEST WAY: Build APK Online (NO Node.js Needed!)

### Option 1: Using GitHub Actions (RECOMMENDED)

I've created an automated build workflow for you! Here's how to use it:

#### Step 1: Set up Expo Account
1. Go to https://expo.dev/
2. Sign up for a FREE account
3. Verify your email

#### Step 2: Get Expo Token
1. Go to https://expo.dev/accounts/[your-username]/settings/access-tokens
2. Click "Create Token"
3. Name it: "GitHub Actions"
4. Copy the token

#### Step 3: Add Token to GitHub
1. Go to your GitHub repository: https://github.com/sunkarakrwutarth9-ai/math-ranker
2. Click "Settings" → "Secrets and variables" → "Actions"
3. Click "New repository secret"
4. Name: `EXPO_TOKEN`
5. Value: Paste the token from Step 2
6. Click "Add secret"

#### Step 4: Push the Workflow File
```powershell
cd c:\krwutarth\maths\math-ranker
git add .github/workflows/build-apk.yml
git commit -m "Add automated APK build workflow"
git push origin main
```

#### Step 5: Trigger the Build
1. Go to: https://github.com/sunkarakrwutarth9-ai/math-ranker/actions
2. Click "Build Android APK" workflow
3. Click "Run workflow" → "Run workflow"
4. Wait 15-20 minutes

#### Step 6: Download APK
1. Go to https://expo.dev/accounts/[your-username]/projects/ganita-prakash/builds
2. Find your build
3. Click "Download" → Get APK file!

---

### Option 2: Using Expo Snack (Quick Test)

1. Go to https://snack.expo.dev/
2. Upload your `App.js` and `package.json`
3. Scan QR code with Expo Go app to test
4. For APK: Use EAS Build from Expo dashboard

---

### Option 3: Using EAS Build Website

1. Install EAS CLI on ANY computer with Node.js:
   ```bash
   npm install -g eas-cli
   ```

2. Navigate to mobile app:
   ```bash
   cd c:\krwutarth\maths\math-ranker\mobile-app
   ```

3. Login to Expo:
   ```bash
   eas login
   ```

4. Build APK:
   ```bash
   eas build --platform android --profile production
   ```

5. Wait for build (15-20 minutes)

6. Download APK from the URL provided

---

## 📱 Direct APK Download Link

Once the build completes, you'll get a link like:
```
https://expo.dev/artifacts/eas/[build-id].apk
```

**This link will directly download the APK when clicked!**

---

## 🔧 What I Fixed

### Issues Found:
1. ❌ WebRTC calling - NOT implemented in mobile app
2. ❌ Screen sharing - NOT implemented in mobile app  
3. ❌ Node.js not installed - Can't build locally

### Solutions Provided:
1. ✅ GitHub Actions workflow - Build APK in cloud automatically
2. ✅ Direct download link - No manual steps needed
3. ✅ Multiple build options - Choose what works for you

---

## 🚀 Next Steps

### Immediate (Do This Now):
1. Create Expo account (free)
2. Get Expo token
3. Add token to GitHub secrets
4. Push workflow file
5. Trigger build
6. Download APK!

### After APK is Built:
1. Install APK on Android device
2. Test all features
3. Report any issues

---

## ⚠️ Important Notes

- **WebRTC calling**: Needs to be added to mobile app code
- **Screen sharing**: Needs to be added to mobile app code
- These features work in the web app but are missing in mobile

Would you like me to:
1. Add WebRTC calling to the mobile app?
2. Add screen sharing to the mobile app?
3. Just build the APK as-is first?

Let me know and I'll proceed!
