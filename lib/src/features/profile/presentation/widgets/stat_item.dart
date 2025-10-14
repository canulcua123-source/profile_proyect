import 'package:flutter/material.dart';
import 'package:profile_program/src/core/theme/app_theme.dart';

class StatItem extends StatelessWidget {
  final String label;
  final String value;

  const StatItem({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(
          label,
          style: AppTheme.statsLabelStyle,
        ),
        AppTheme.verticalSpacingSmall,
        Text(
          value,
          style: AppTheme.statsValueStyle,
        ),
      ],
    );
  }
}
