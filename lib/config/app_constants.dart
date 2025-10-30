class AppConstants {
  // API Configuration
  static const String ayrshareBaseUrl = 'https://app.ayrshare.com/api';
  static const String apiKey = 'YOUR_AYRSHARE_API_KEY'; // Replace with your actual API key
  
  // App Info
  static const String appName = 'Contentflow Pro';
  static const String appVersion = '1.0.0';
  
  // Social Media Platforms
  static const List<String> socialPlatforms = [
    'facebook',
    'twitter',
    'instagram',
    'linkedin',
    'pinterest',
    'youtube',
    'tiktok',
    'reddit',
  ];
  
  // Local Storage Keys
  static const String keyUserToken = 'user_token';
  static const String keyUserEmail = 'user_email';
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyApiKey = 'ayrshare_api_key';
  
  // UI Constants
  static const double sidebarWidth = 280.0;
  static const double sidebarCollapsedWidth = 70.0;
  static const double mobileBreakpoint = 768.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
}
