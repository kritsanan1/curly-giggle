# Contentflow Pro - AI Social Media Management

แอปพลิเคชัน Flutter สำหรับจัดการโซเชียลมีเดียด้วย AI โดยใช้ Ayrshare API

## 🌟 คุณสมบัติหลัก

- ✅ **Dashboard Overview** - แสดงสถิติและภาพรวมของโซเชียลมีเดีย
- ✅ **Content Calendar** - วางแผนและจัดการตารางโพสต์
- ✅ **Social Messages** - จัดการข้อความจากทุกแพลตฟอร์ม
- ✅ **Social Comments** - ตอบกลับและจัดการความคิดเห็น
- ✅ **Upload Posts** - สร้างและกำหนดเวลาโพสต์
- ✅ **Connect Socials** - เชื่อมต่อบัญชีโซเชียลมีเดีย
- ✅ **Profile & Settings** - จัดการโปรไฟล์และการตั้งค่า

## 🛠️ เทคโนโลยีที่ใช้

- **Flutter 3.35.4** - Framework หลัก
- **Dart 3.9.2** - ภาษาโปรแกรม
- **flutter_riverpod 2.6.1** - State Management
- **go_router 14.6.2** - Navigation System
- **Ayrshare API** - Social Media Integration
- **Material Design 3** - UI Components

## 📦 Dependencies หลัก

```yaml
dependencies:
  flutter_riverpod: 2.6.1      # State Management
  go_router: 14.6.2             # Navigation
  http: 1.5.0                   # HTTP Client
  dio: 5.7.0                    # Advanced HTTP
  shared_preferences: 2.5.3     # Local Storage
  hive: 2.2.3                   # NoSQL Database
  table_calendar: 3.1.2         # Calendar Widget
  fl_chart: 0.70.1              # Charts & Analytics
```

## 🚀 การติดตั้งและรัน

### 1. ติดตั้ง Dependencies
```bash
flutter pub get
```

### 2. ตั้งค่า Ayrshare API Key
แก้ไขไฟล์ `lib/config/app_constants.dart`:
```dart
static const String apiKey = 'YOUR_AYRSHARE_API_KEY';
```

### 3. รันแอป (Development)
```bash
# สำหรับ Web
flutter run -d chrome

# สำหรับ Mobile
flutter run
```

### 4. Build Production
```bash
# Web
flutter build web --release

# Android APK
flutter build apk --release

# iOS (requires macOS)
flutter build ios --release
```

## 📱 โครงสร้างโปรเจค

```
lib/
├── config/              # Configuration files
│   ├── app_constants.dart
│   └── app_theme.dart
├── models/              # Data models
│   ├── user_model.dart
│   ├── post_model.dart
│   └── social_account_model.dart
├── providers/           # Riverpod state providers
│   ├── auth_provider.dart
│   ├── post_provider.dart
│   └── analytics_provider.dart
├── screens/             # UI screens
│   ├── auth/           # Authentication screens
│   ├── dashboard/      # Dashboard screen
│   ├── calendar/       # Calendar screen
│   ├── messages/       # Messages screen
│   ├── comments/       # Comments screen
│   ├── upload/         # Upload posts screen
│   ├── connect/        # Connect socials screen
│   └── profile/        # Profile & settings screens
├── services/            # API services
│   └── ayrshare_service.dart
├── widgets/             # Reusable widgets
│   └── main_layout.dart
├── app_router.dart      # App routing configuration
└── main.dart            # App entry point
```

## 🎨 Design Features

- **Mobile-First Responsive Design** - ปรับตัวตามขนาดหน้าจอ
- **Touch-Optimized UI** - เหมาะสำหรับการใช้งานบนมือถือ
- **Smooth Animations** - การเคลื่อนไหวที่ลื่นไหล
- **Material Design 3** - ดีไซน์ทันสมัย
- **Accessible** - รองรับการเข้าถึง

## 🔐 Authentication

แอปใช้ระบบ Authentication แบบง่าย:
- Email และ Password
- Local Storage ด้วย SharedPreferences
- Auto-redirect ด้วย go_router

**Demo Account:**
- Email: test@example.com
- Password: 123456 (หรือ password ใดก็ได้ที่มากกว่า 6 ตัวอักษร)

## 🌐 Supported Social Platforms

- Facebook
- Twitter
- Instagram
- LinkedIn
- Pinterest
- YouTube
- TikTok
- Reddit

## 📊 Dashboard Analytics

- Total Posts Count
- Scheduled Posts
- Engagement Metrics
- Reach Statistics
- Platform Distribution Charts
- Engagement Trends

## 🔄 State Management

ใช้ **Riverpod** สำหรับจัดการ state:
- `authProvider` - Authentication state
- `postProvider` - Posts management
- `analyticsProvider` - Analytics data

## 🛣️ Navigation Routes

```dart
/splash          # Splash screen
/login           # Login screen
/signup          # Signup screen
/dashboard       # Dashboard (protected)
/calendar        # Calendar (protected)
/messages        # Messages (protected)
/comments        # Comments (protected)
/upload          # Upload posts (protected)
/connect         # Connect socials (protected)
/profile         # Profile (protected)
/settings        # Settings (protected)
```

## 🔧 API Integration

แอปใช้ **Ayrshare API** สำหรับ:
- Create Posts
- Schedule Posts
- Get Post History
- Manage Comments
- Upload Media
- Get Analytics
- Manage Social Profiles

## 📱 Mobile Responsive

- **Desktop** (>768px): Sidebar + Full Layout
- **Mobile** (<768px): Drawer Navigation + Compact Layout
- **Touch Gestures**: Optimized for mobile
- **Safe Area**: Proper handling of device notches

## 🎯 Todo / Future Enhancements

- [ ] Implement Stripe Payment Integration
- [ ] Add Subscription Management
- [ ] Real-time Notifications
- [ ] Advanced Analytics Dashboard
- [ ] AI-Powered Content Suggestions
- [ ] Media Library Management
- [ ] Team Collaboration Features
- [ ] Bulk Post Scheduling

## 📝 License

This project is for demonstration purposes.

## 👨‍💻 Developer Notes

- Ensure Ayrshare API key is configured
- Test authentication flow before deployment
- Update social platform credentials
- Configure Firebase for production (optional)
- Set up proper error handling for API calls

## 🐛 Known Issues

- API key needs to be configured for live data
- Social platform authentication requires OAuth setup
- Some features are demo/mock implementations

## 📞 Support

For issues and questions:
- Check Ayrshare API documentation
- Review Flutter documentation
- Contact development team

---

Built with ❤️ using Flutter & Ayrshare API
