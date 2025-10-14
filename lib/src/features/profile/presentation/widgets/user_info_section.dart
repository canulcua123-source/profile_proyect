import 'package:flutter/material.dart';
import 'package:profile_program/src/core/theme/app_theme.dart';

class UserInfoSection extends StatelessWidget {
  const UserInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          'Gustavo Gonzalez',
          style: AppTheme.headlineStyle,
        ),
        AppTheme.verticalSpacingXSmall,
        Text(
          '@gusglez27',
          style: AppTheme.usernameStyle,
        ),
      ],
    );
  }
}
