import 'package:flutter/material.dart';
import 'package:plantika/core/themes/app_theme.dart';

class CareRecommendationsCard extends StatelessWidget {
  const CareRecommendationsCard({
    required this.recommendations,
    super.key,
  });

  final List<String> recommendations;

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
                Icon(Icons.eco_outlined, color: AppColors.primaryDark),
                Text(
                  'Recomendaciones de Cuidado',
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
              children: recommendations.map((item) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    spacing: 8,
                    children: [
                      const Icon(
                        Icons.chevron_right,
                        size: 20,
                        color: AppColors.primaryDark,
                      ),
                      Expanded(
                        child: Text(
                          item,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.onSurface,
                          ),
                        ),
                      ),
                    ],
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
