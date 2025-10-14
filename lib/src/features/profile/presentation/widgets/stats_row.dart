import 'package:flutter/material.dart';
import 'package:profile_program/src/features/profile/presentation/widgets/stat_item.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: <Widget>[
        Expanded(
          child: StatItem(
            label: 'Publicaciones',
            value: '536',
          ),
        ),
        Expanded(
          child: StatItem(
            label: 'Seguidores',
            value: '5790',
          ),
        ),
        Expanded(
          child: StatItem(
            label: 'Seguidos',
            value: '10',
          ),
        ),
      ],
    );
  }
}
