import 'package:flutter/material.dart';

class AppTheme {
  // Colors
  static const Color scaffoldBackground = Color.fromARGB(255, 142, 129, 166);
  static final Color cardGradientStart = Colors.purple.shade100;
  static const Color cardGradientEnd = Colors.white;
  static final Color shadowColor = Colors.black.withAlpha(51);
  static const Color usernameColor = Colors.grey;
  static const Color statsLabelColor = Colors.grey;
  static const Color verificationBadgeColor = Colors.blue;
  static const Color verificationIconColor = Colors.white;

  // Text Styles
  static const TextStyle headlineStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle usernameStyle = TextStyle(
    fontSize: 16,
    color: usernameColor,
  );
  static const TextStyle statsLabelStyle = TextStyle(
    fontSize: 14,
    color: statsLabelColor,
  );
  static const TextStyle statsValueStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  // Spacing
  static const double spacingXSmall = 4.0;
  static const double spacingSmall = 5.0;
  static const double spacingMedium = 16.0;
  static const double spacingLarge = 24.0;

  static const SizedBox verticalSpacingXSmall = SizedBox(height: spacingXSmall);
  static const SizedBox verticalSpacingSmall = SizedBox(height: spacingSmall);
  static const SizedBox verticalSpacingMedium = SizedBox(height: spacingMedium);
  static const SizedBox verticalSpacingLarge = SizedBox(height: spacingLarge);

  // Sizes
  static const double avatarRadius = 60.0;
  static const double verificationIconSize = 20.0;
}
