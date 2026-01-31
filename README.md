# Math Ranker - CBSE Class 6 Mathematics Learning App

A comprehensive exam proctoring and learning application for CBSE Class 6 Mathematics (Ganita Prakash).

## Features

- 10 Chapters covering CBSE Class 6 Mathematics curriculum
- Interactive quizzes and assessments
- Screen sharing for exam proctoring
- Video/Audio calls with WebRTC
- WhatsApp-style chat messaging
- Voice messages
- AI-powered tutoring assistant
- Birthday wishes based on date of birth
- Profile photo upload and display
- Admin dashboard for user management
- Certificate generation

## Project Structure

```
math-ranker/
├── mobile-app/     # React Native Expo mobile application
├── web-app/        # Web application (HTML/CSS/JS)
└── backend/        # FastAPI Python backend
```

## Mobile App

Built with React Native and Expo. Features include:
- Google Sign-In authentication
- WebRTC video/audio calling
- Screen sharing during exams
- Offline PDF textbook viewing
- Push notifications

### Building the APK

```bash
cd mobile-app
npm install
npx expo export --platform android
cd android
./gradlew assembleRelease
```

## Web App

Static web application with all features. Deploy to any static hosting service.

## Backend

FastAPI backend with SQLite database. Features:
- User authentication (JWT)
- Chat messaging API
- WebRTC signaling
- Admin dashboard API
- Birthday check API

### Running the Backend

```bash
cd backend
pip install -r requirements.txt
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

## Deployed URLs

- Web App: https://cbse-ai-learning-app-o4rl0um1.devinapps.com
- Backend API: https://app-zmatwbmr.fly.dev

## License

MIT License
