import 'package:flutter/material.dart';

class AppConstants {
  // Website URL
  static const String websiteUrl = 'https://www.gameofcreators.com/';
  static const String websiteDomain = 'gameofcreators.com';

  // App Info
  static const String appName = 'Game of Creators';
  static const String appVersion = '2.0.0';

  // WebView Settings
  static const bool enableJavaScript = true;
  static const bool enableDomStorage = true;
  static const bool enableCache = true;

  // WebView Performance Optimizations
  static const bool enableWebViewPreloading = true; // Preload WebView during splash
  static const bool enableResourceBlocking = false; // Block third-party resources (ads, trackers)
  static const bool enableDNSPrefetch = true; // Prefetch DNS for faster resource loading
  static const bool enablePassiveEventListeners = true; // Better scroll performance

  // Theme Colors (match the web platform: black / white / orange)
  static const Color primaryColor = Color(0xFFF26627); // brand orange
  static const Color primaryColorLight = Color(0xFFF7941D); // orange gradient end
  static const Color secondaryColor = Color(0xFFA1A1AA); // muted text
  static const Color backgroundColor = Color(0xFF000000);
  static const Color darkBackgroundColor = Color(0xFF000000);
  static const Color surfaceColor = Color(0xFF111111); // cards, sheets
  static const Color borderColor = Color(0xFF262626);
  static const Color accentColor = primaryColor;
  static const Color splashBackground = Color(0xFF000000);
  static const Color textColor = Color(0xFFFFFFFF);
  static const Color successColor = Color(0xFF22C55E);
  static const Color errorColor = Color(0xFFEF4444);

  // Splash timing: shown at least this long, and at most until the page is ready
  static const Duration splashMinDuration = Duration(milliseconds: 700);
  static const Duration splashMaxDuration = Duration(seconds: 4);

  // Error Messages
  static const String noInternetTitle = "You're offline";
  static const String noInternetMessage =
      'Check your internet connection and try again.';
  static const String loadErrorTitle = "Couldn't load this page";
  static const String loadErrorMessage =
      'Something went wrong while loading. Please try again.';
  static const String timeoutMessage =
      'Request timed out. Please check your connection.';

  // Double tap to exit
  static const Duration exitWarningDuration = Duration(seconds: 2);
  static const String exitWarningMessage = 'Press back again to exit';

  // Timeouts
  static const Duration pageLoadTimeout = Duration(seconds: 30);
  static const Duration connectionTimeout = Duration(seconds: 10);

  // Supabase Configuration
  // TODO: Replace with your actual Supabase URL and anon key
  // Get these from: https://app.supabase.com/project/_/settings/api
  static const String supabaseUrl = 'https://rjprmbjqetxkramwbrqo.supabase.co';
  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJqcHJtYmpxZXR4a3JhbXdicnFvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDQ4NzUyMjYsImV4cCI6MjA2MDQ1MTIyNn0._jq3BVcbk-6q1g5bkjZVQqLFLU5fPd3CZyIjpMrLqvs';

  // Google Sign-In Configuration
  // TODO: Replace with your Web Client ID from Google Cloud Console
  // This should be the Web Client ID (not Android/iOS client ID)
  // Get it from: https://console.cloud.google.com/apis/credentials
  static const String googleWebClientId =
      '942484778913-sfo3qenvqmdlcu1c6sshr20dluj6p53p.apps.googleusercontent.com';
}
