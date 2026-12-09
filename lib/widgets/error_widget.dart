import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Full-screen error state with a retry button.
class CustomErrorWidget extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onRetry;
  final IconData? icon;

  const CustomErrorWidget({
    super.key,
    required this.title,
    required this.message,
    required this.onRetry,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppConstants.backgroundColor,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppConstants.primaryColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppConstants.primaryColor.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Icon(
                    icon ?? Icons.error_outline_rounded,
                    size: 32,
                    color: AppConstants.primaryColor,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppConstants.textColor,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppConstants.secondaryColor,
                    fontSize: 14,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(Icons.refresh_rounded, size: 20),
                    label: const Text('Try again'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppConstants.textColor,
                      foregroundColor: AppConstants.backgroundColor,
                      textStyle: Theme.of(context).textTheme.labelLarge
                          ?.copyWith(fontSize: 15, fontWeight: FontWeight.w600),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// No internet connection error widget
class NoInternetWidget extends StatelessWidget {
  final VoidCallback onRetry;

  const NoInternetWidget({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return CustomErrorWidget(
      title: AppConstants.noInternetTitle,
      message: AppConstants.noInternetMessage,
      onRetry: onRetry,
      icon: Icons.wifi_off_rounded,
    );
  }
}

/// Page load error widget
class PageLoadErrorWidget extends StatelessWidget {
  final VoidCallback onRetry;

  const PageLoadErrorWidget({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return CustomErrorWidget(
      title: AppConstants.loadErrorTitle,
      message: AppConstants.loadErrorMessage,
      onRetry: onRetry,
      icon: Icons.cloud_off_rounded,
    );
  }
}
