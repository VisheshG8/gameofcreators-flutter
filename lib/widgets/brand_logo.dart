import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// The Game of Creators mark with the wordmark underneath, as on the website.
class BrandLogo extends StatelessWidget {
  final double size;
  final bool showWordmark;

  const BrandLogo({super.key, this.size = 96, this.showWordmark = true});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/logo.png',
          width: size,
          height: size,
          filterQuality: FilterQuality.medium,
        ),
        if (showWordmark) ...[
          SizedBox(height: size * 0.28),
          Text(
            AppConstants.appName,
            style: TextStyle(
              color: AppConstants.textColor,
              fontSize: size * 0.21,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          ),
        ],
      ],
    );
  }
}
