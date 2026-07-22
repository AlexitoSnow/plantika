import 'package:flutter/material.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/catalog/domain/domain.dart';

class PlantDifficultyBadge extends StatelessWidget {
  const PlantDifficultyBadge({
    required this.difficulty,
    super.key,
  });

  final PlantDifficulty difficulty;

  @override
  Widget build(BuildContext context) {
    final (bgColor, textColor, label) = switch (difficulty) {
      PlantDifficulty.easy => (
          AppColors.difficultyEasy.withValues(alpha: 0.15),
          AppColors.difficultyEasy,
          'Fácil',
        ),
      PlantDifficulty.medium => (
          AppColors.difficultyMedium.withValues(alpha: 0.15),
          AppColors.difficultyMedium,
          'Media',
        ),
      PlantDifficulty.hard => (
          AppColors.difficultyHard.withValues(alpha: 0.15),
          AppColors.difficultyHard,
          'Difícil',
        ),
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
        ),
      ),
    );
  }
}
