import 'package:flutter/material.dart';
import 'package:plantika/core/themes/app_theme.dart';

class QuickDiagnosticCard extends StatelessWidget {
  const QuickDiagnosticCard({
    required this.diagnostics,
    super.key,
  });

  final List<String> diagnostics;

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
            const Row(
              spacing: 8,
              children: [
                Icon(Icons.search, color: AppColors.primaryDark),
                Text(
                  'Diagnóstico Rápido',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.primaryDark,
                  ),
                ),
              ],
            ),
            Column(
              spacing: 8,
              children: diagnostics.map((item) {
                return DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.primaryLightVariant.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
