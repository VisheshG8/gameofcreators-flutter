import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
import '../constants/app_constants.dart';
import '../services/notification_service.dart';
import '../widgets/brand_logo.dart';
import 'webview_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  String? _initialUrl; // URL to load when WebView opens
  bool _coldStartChecked = false;
  WebViewController? _preloadedController; // Preloaded WebView for instant display
  bool _pageReady = false; // Preloaded page has painted enough to show
  bool _navigated = false;
  final Stopwatch _shownFor = Stopwatch()..start();

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    // Initialize animations
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
      ),
    );

    // Start animation
    _animationController.forward();

    // CRITICAL: Check for cold start URL from NotificationService
    _handleColdStart();

    // OPTIMIZATION: Preload WebView while splash screen is showing
    _preloadWebView();
  }

  /// Preload WebView in background during splash screen for instant display
  Future<void> _preloadWebView() async {
    try {
      debugPrint('🚀 Preloading WebView...');

      // Create WebView controller with optimized platform-specific params
      late final PlatformWebViewControllerCreationParams params;

      if (WebViewPlatform.instance is WebKitWebViewPlatform) {
        params = WebKitWebViewControllerCreationParams(
          allowsInlineMediaPlayback: true,
          mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
        );
      } else if (WebViewPlatform.instance is AndroidWebViewPlatform) {
        params = AndroidWebViewControllerCreationParams();
      } else {
        params = const PlatformWebViewControllerCreationParams();
      }

      _preloadedController = WebViewController.fromPlatformCreationParams(params);

      // Configure with performance optimizations
      await _preloadedController!.setJavaScriptMode(JavaScriptMode.unrestricted);
      await _preloadedController!.setBackgroundColor(AppConstants.backgroundColor);

      // Platform-specific optimizations
      if (_preloadedController!.platform is AndroidWebViewController) {
        final androidController = _preloadedController!.platform as AndroidWebViewController;

        androidController.setMediaPlaybackRequiresUserGesture(false);
        androidController.enableZoom(false);
        await androidController.setUserAgent(
          await WebViewScreen.androidUserAgent(androidController),
        );
      } else if (_preloadedController!.platform is WebKitWebViewController) {
        final iosController = _preloadedController!.platform as WebKitWebViewController;

        // Set optimized User-Agent for iOS
        iosController.setUserAgent(
          'Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1 GameOfCreators-Mobile/iOS',
        );

      }

      // Determine URL to preload
      final urlToPreload = _initialUrl ?? AppConstants.websiteUrl;
      debugPrint('🌐 Preloading URL: $urlToPreload');

      // Leave the splash as soon as the page has painted enough to show
      await _preloadedController!.setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (progress >= 70) _markPageReady();
          },
          onPageFinished: (_) => _markPageReady(),
          onWebResourceError: (error) {
            if (error.isForMainFrame ?? true) _markPageReady();
          },
        ),
      );

      // Start loading the URL in background
      await _preloadedController!.loadRequest(Uri.parse(urlToPreload));

      debugPrint('✅ WebView preloaded successfully');
    } catch (e) {
      debugPrint('⚠️ WebView preload failed (will load normally): $e');
      _preloadedController = null;
      _markPageReady();
    }
  }

  /// Handle cold start - check if app was opened by deep link or notification
  Future<void> _handleColdStart() async {
    try {
      debugPrint('❄️ Checking for cold start URL...');

      // REMOVED DIRECT CHECK: _appLinks.getInitialLink()
      // REASON: Main.dart already checked this. We don't want to check twice.
      // ONLY check NotificationService (Single Source of Truth)
      final pendingNotificationUrl = NotificationService().getPendingNotificationUrl();
      if (pendingNotificationUrl != null) {
        debugPrint('❄️ Cold start URL found in Service: $pendingNotificationUrl');
        _initialUrl = pendingNotificationUrl;
      } else {
        debugPrint('✅ No cold start URL - will load home page');
      }
    } catch (e) {
      debugPrint('❌ Error checking cold start: $e');
    } finally {
      _coldStartChecked = true;
      _navigateToWebView();
    }
  }

  void _markPageReady() {
    if (_pageReady) return;
    _pageReady = true;
    _navigateToWebView();
  }

  /// Leave the splash once the cold start check is done and the page is
  /// ready (or the max wait has passed), but never before the min duration.
  void _navigateToWebView() {
    if (!_coldStartChecked) return;
    if (!_pageReady) {
      // Safety net: don't keep people on the splash if the network is slow
      Future.delayed(AppConstants.splashMaxDuration, _markPageReady);
      return;
    }
    final wait = AppConstants.splashMinDuration - _shownFor.elapsed;
    Future.delayed(wait.isNegative ? Duration.zero : wait, () {
      if (!mounted || _navigated) return;
      _navigated = true;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 250),
          pageBuilder: (_, _, _) => WebViewScreen(
            initialUrl: _initialUrl,
            preloadedController: _preloadedController,
          ),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      );
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.splashBackground,
      body: Center(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: child,
              ),
            );
          },
          child: const BrandLogo(size: 96),
        ),
      ),
    );
  }
}
