import 'package:flutter/material.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/catalog/domain/domain.dart';
import 'plant_difficulty_badge.dart';

class PlantListTileItem extends StatelessWidget {
  const PlantListTileItem({
    required this.plant,
    required this.onTap,
    super.key,
  });

  final CatalogPlant plant;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            spacing: 12,
            children: [
              Text(
                plant.imageUrl,
                style: const TextStyle(fontSize: 36),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      plant.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    Text(
                      plant.scientificName,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      spacing: 12,
                      children: [
                        Text('☀️ ${plant.light}', style: const TextStyle(fontSize: 10, color: AppColors.primaryDark)),
                        Text('💧 ${plant.watering}', style: const TextStyle(fontSize: 10, color: AppColors.primaryDark)),
                        Text('🌡️ ${plant.temperature}', style: const TextStyle(fontSize: 10, color: AppColors.primaryDark)),
                      ],
                    ),
                  ],
                ),
              ),
              PlantDifficultyBadge(difficulty: plant.difficulty),
            ],
          ),
        ),
      ),
    );
  }
}

class PlantGridCardItem extends StatelessWidget {
  const PlantGridCardItem({
    required this.plant,
    required this.onTap,
    super.key,
  });

  final CatalogPlant plant;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.primaryLightVariant.withValues(alpha: 0.25),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primaryLightVariant,
            width: 1,
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 2,
                children: [
                  Text(
                    plant.imageUrl,
                    style: const TextStyle(fontSize: 34),
                  ),
                  Text(
                    plant.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: AppColors.primaryDark,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    plant.scientificName,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Flexible(
                        child: Text(
                          '☀️ ${plant.light}',
                          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          '💧 ${plant.watering}',
                          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          '🌡️ ${plant.temperature}',
                          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              top: 6,
              right: 6,
              child: PlantDifficultyBadge(difficulty: plant.difficulty),
            ),
          ],
        ),
      ),
    );
  }
}
