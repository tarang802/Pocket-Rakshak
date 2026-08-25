import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

enum GuardianStatus { active, attention, off }

/// Shared status card used on the home screen for all three guardians —
/// one widget, three instances, keeps the UI consistent.
class GuardianStatusCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final GuardianStatus status;
  final VoidCallback onTap;

  const GuardianStatusCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.onTap,
  });

  Color get _statusColor => switch (status) {
        GuardianStatus.active => AppColors.sage,
        GuardianStatus.attention => AppColors.terracotta,
        GuardianStatus.off => Colors.grey,
      };

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(backgroundColor: _statusColor, radius: 6),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(subtitle),
      ),
    );
  }
}
