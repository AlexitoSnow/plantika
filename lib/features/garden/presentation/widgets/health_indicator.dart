import 'package:flutter/material.dart';
import 'package:plantika/core/themes/app_theme.dart';

class HealthIndicator extends StatelessWidget {
  const HealthIndicator({
    required this.percentage,
    super.key,
  });

  final int percentage;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Text(
          'Salud óptima ($percentage%)',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: AppColors.primaryDark,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: percentage / 100.0,
            minHeight: 12,
            backgroundColor: AppColors.primaryLightVariant,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primaryDark),
          ),
        ),
      ],
    );
  }
}

class DetailMetricChip extends StatelessWidget {
  const DetailMetricChip({
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
  });

  final Widget icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.background.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 4,
            children: [
              icon,
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: AppColors.primaryDark,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
