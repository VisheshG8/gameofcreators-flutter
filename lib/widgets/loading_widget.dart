import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import 'brand_logo.dart';

/// Full-screen loading state shown while the first page loads.
class LoadingWidget extends StatelessWidget {
  final String? message;
  final double? progress;

  const LoadingWidget({super.key, this.message, this.progress});

  @override
  Widget build(BuildContext context) {
    final hasProgress = progress != null && progress! > 0;
    return ColoredBox(
      color: AppConstants.backgroundColor,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BrandLogo(size: 72, showWordmark: false),
            const SizedBox(height: 32),
            SizedBox(
              width: 140,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: hasProgress ? progress : null,
                  minHeight: 3,
                  backgroundColor: AppConstants.borderColor,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppConstants.primaryColor,
                  ),
                ),
              ),
            ),
            if (message != null) ...[
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppConstants.secondaryColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class InlineLoadingWidget extends StatelessWidget {
  final Color? color;
  final double? size;

  const InlineLoadingWidget({super.key, this.color, this.size});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size ?? 32,
        height: size ?? 32,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          valueColor: AlwaysStoppedAnimation<Color>(
            color ?? AppConstants.primaryColor,
          ),
        ),
      ),
    );
  }
}
