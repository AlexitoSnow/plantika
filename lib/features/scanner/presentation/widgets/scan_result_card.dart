import 'package:flutter/material.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/scanner/domain/domain.dart';

class ScanResultCard extends StatelessWidget {
  const ScanResultCard({
    required this.state,
    super.key,
  });

  final ScanState state;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Compatibilidad de zona',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.primaryDark,
                  ),
                ),
                Text(
                  '${state.compatibilityPercentage}%',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Color(0xFF00C853),
                  ),
                ),
              ],
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: state.compatibilityPercentage / 100.0,
                minHeight: 12,
                backgroundColor: AppColors.primaryLightVariant,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF00C853),
                ),
              ),
            ),
            const Row(
              spacing: 6,
              children: [
                Text(
                  'Ideal',
                  style: TextStyle(
                    color: Color(0xFF00C853),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Icon(
                  Icons.check_box,
                  color: Color(0xFF00C853),
                  size: 18,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
