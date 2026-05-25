# EduSys - Student Management System

![Flutter](https://img.shields.io/badge/Flutter-3.19-blue)
![Firebase](https://img.shields.io/badge/Firebase-11.0-orange)
![License](https://img.shields.io/badge/License-MIT-green)

A production-ready, enterprise-grade Student Management System mobile application built with Flutter for Android and iOS. This application supports four authenticated roles with strict role-based access control: Student, Parent, Teacher, and Administrator.

## 🚀 Features

### 🔐 Authentication & Security
- Email/password authentication with Firebase Auth
- JWT/session handling
- Role-based authorization (Student, Parent, Teacher, Admin)
- Firebase security rules
- Secure Firestore access
- Password reset functionality
- Session persistence
- Account approval system
- Secure logout
- Device session handling

### 🎓 Student Features
- Personal dashboard
- Profile management
- Attendance tracking
- Grade/result viewing
- Assignment management
- Assignment submissions
- Timetable/schedule
- Notifications
- Real-time messaging
- Report card download (PDF)
- Academic progress analytics

### 👨‍👩‍👧‍👦 Parent Features
- Child monitoring dashboard
- Attendance monitoring
- Grade monitoring
- School announcements
- Fee/payment tracking
- Communication with teachers
- Push notifications
- Student progress insights

### 👨‍🏫 Teacher Features
- Teacher dashboard
- Manage classes
- Manage subjects
- Assignment creation
- Attendance management
- Grade submission
- Student performance analytics
- Messaging system
- Upload study materials
- Publish announcements

### 👨‍💼 Admin Features
- Enterprise admin panel
- User management system
- Role management
- School/class management
- Subject management
- Analytics dashboard
- Report generation
- Approval workflows
- Notification management
- System configuration
- Activity monitoring

### 🎨 UI/UX Features
- Premium modern UI design
- Professional animations
- Smooth transitions
- Material 3 design system
- Adaptive layouts
- Dark/light themes
- Consistent typography
- Reusable design system
- Skeleton loaders
- Accessibility support
- High-performance rendering

### 🛠️ Advanced Features
- Real-time chat system
- QR-based attendance
- AI-powered student analytics
- Push notification system
- Calendar integration
- File upload/download
- PDF generation
- Multi-language support
- Cloud functions support
- Audit logs

## 🏗️ Architecture

### Tech Stack
- **Flutter** (latest stable)
- **Dart**
- **Firebase** (Authentication, Firestore, Storage, Cloud Messaging)
- **Riverpod** for state management
- **GoRouter** for navigation
- **Clean Architecture** + Feature-First Structure
- **MVVM** architecture
- **Repository pattern**
- **Dependency Injection**
- **SOLID principles**
- **Material 3** UI System

### Project Structure
```
lib/
├── core/                    # Core application layer
│   ├── constants/          # App constants
│   ├── enums/              # Enums
│   ├── extensions/         # Dart extensions
│   ├── theme/              # App theme
│   ├── utils/              # Utilities
│   └── widgets/            # Reusable widgets
├── data/                   # Data layer
│   ├── models/             # Data models
│   ├── repositories/       # Repository implementations
│   └── datasources/        # Data sources (local/remote)
├── domain/                 # Domain layer
│   ├── entities/           # Business entities
│   ├── repositories/       # Repository interfaces
│   └── usecases/           # Business logic
├── features/               # Feature-based modules
│   ├── auth/               # Authentication feature
│   ├── dashboard/          # Dashboard feature
│   ├── student/            # Student feature
│   ├── parent/             # Parent feature
│   ├── teacher/            # Teacher feature
│   ├── admin/              # Admin feature
│   └── shared/             # Shared feature components
└── presentation/           # Presentation layer
    ├── providers/          # State providers
    ├── routes/             # App routing
    └── screens/            # UI screens
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>= 3.19.0)
- Dart SDK (>= 3.3.0)
- Firebase account
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/Mikiyaskifle/Student-Management-System-mobile-application-for-Android-and-iOS-using-Flutter.git
   cd Student-Management-System-mobile-application-for-Android-and-iOS-using-Flutter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Setup Firebase**
   - Create a new Firebase project
   - Add Android and iOS apps to your Firebase project
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in the appropriate directories:
     - Android: `android/app/google-services.json`
     - iOS: `ios/Runner/GoogleService-Info.plist`

4. **Configure environment variables**
   - Copy `.env.example` to `.env`
   - Update the values with your Firebase configuration

5. **Run the app**
   ```bash
   flutter run
   ```

### Build Commands

- **Run in debug mode**: `flutter run`
- **Build for Android**: `flutter build apk`
- **Build for iOS**: `flutter build ios`
- **Build for web**: `flutter build web`
- **Run tests**: `flutter test`
- **Generate code**: `flutter pub run build_runner build --delete-conflicting-outputs`

## 📱 Screenshots

*(Screenshots will be added after implementation)*

## 🔧 Configuration

### Environment Variables
Create a `.env` file in the root directory:
```env
FIREBASE_API_KEY=your_api_key
FIREBASE_AUTH_DOMAIN=your_auth_domain
FIREBASE_PROJECT_ID=your_project_id
FIREBASE_STORAGE_BUCKET=your_storage_bucket
FIREBASE_MESSAGING_SENDER_ID=your_messaging_sender_id
FIREBASE_APP_ID=your_app_id
FIREBASE_MEASUREMENT_ID=your_measurement_id
SENTRY_DSN=your_sentry_dsn
```

### Firebase Setup
1. Enable Authentication (Email/Password)
2. Enable Firestore Database
3. Enable Cloud Storage
4. Enable Cloud Messaging
5. Set up security rules
6. Configure indexes for optimal queries

## 🧪 Testing

The project includes comprehensive testing:
- Unit tests for business logic
- Widget tests for UI components
- Integration tests for end-to-end flows
- Mock implementations for dependencies

Run tests with:
```bash
flutter test
```

## 📊 Database Schema

### Firestore Collections
- `users` - User profiles and authentication data
- `students` - Student-specific data
- `parents` - Parent-specific data
- `teachers` - Teacher-specific data
- `admins` - Admin-specific data
- `classes` - Class information
- `subjects` - Subject information
- `attendance` - Attendance records
- `assignments` - Assignment data
- `grades` - Grade records
- `announcements` - School announcements
- `messages` - Chat messages
- `notifications` - Push notifications
- `fees` - Fee payment records
- `reports` - Generated reports

## 🚀 Deployment

### Android (Play Store)
1. Generate signing key
2. Configure build.gradle
3. Create release build
4. Upload to Google Play Console

### iOS (App Store)
1. Configure Xcode project
2. Create App Store provisioning profile
3. Archive and upload via Xcode
4. Submit for review

### Web
1. Build for web: `flutter build web`
2. Deploy to Firebase Hosting or any static hosting

## 📈 Performance Optimization

- Code splitting and lazy loading
- Image optimization and caching
- Database indexing
- Network request optimization
- Memory management
- Battery optimization
- App size optimization

## 🔒 Security

- Input validation and sanitization
- Secure storage for sensitive data
- HTTPS for all network requests
- Firebase security rules
- Role-based access control
- Session management
- Audit logging

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

- **Mikiyas Kifle** - *Initial work* - [Mikiyaskifle](https://github.com/Mikiyaskifle)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase team for backend services
- Riverpod team for state management
- All open-source contributors

## 📞 Support

For support, email mykeykifle@gmail.com or create an issue in the repository.

---

**Built with ❤️ using Flutter & Firebase**