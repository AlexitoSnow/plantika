import 'package:flutter/material.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/catalog/domain/domain.dart';
import 'package:plantika/features/catalog/presentation/widgets/widgets.dart';

class PlantDetailView extends StatelessWidget {
  const PlantDetailView({
    required this.plant,
    super.key,
  });

  final CatalogPlant plant;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const BackButton(color: AppColors.onPrimary),
        title: Text(
          plant.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.onPrimary,
          ),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: PlantDifficultyBadge(difficulty: plant.difficulty),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 16,
                children: [
                  // Featured Plant Image
                  Image.asset(
                    plant.imageUrl,
                    height: 120,
                    width: 120,
                    fit: .cover,
                  ),

                  // Basic Info Header Box
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 4,
                              children: [
                                Text(
                                  plant.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                                Text(
                                  plant.scientificName,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Chip(
                                  label: Text(plant.locationType),
                                  backgroundColor: AppColors.primaryLight
                                      .withValues(alpha: 0.4),
                                  side: BorderSide.none,
                                  labelStyle: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.primaryDark,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Care Cards 2x2 Grid (Luz, Riego, Temperatura, Humedad)
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.5,
                    children: [
                      _CareCard(
                        icon: Icons.wb_sunny_outlined,
                        title: 'LUZ',
                        value: plant.light,
                      ),
                      _CareCard(
                        icon: Icons.water_drop_outlined,
                        title: 'RIEGO',
                        value: plant.watering,
                      ),
                      _CareCard(
                        icon: Icons.thermostat_outlined,
                        title: 'TEMPERATURA',
                        value: plant.temperature,
                      ),
                      _CareCard(
                        icon: Icons.water_outlined,
                        title: 'HUMEDAD',
                        value: plant.humidity,
                      ),
                    ],
                  ),

                  // Care Instructions Box
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 8,
                        children: [
                          const Row(
                            spacing: 8,
                            children: [
                              Text('📋', style: TextStyle(fontSize: 18)),
                              Text(
                                'Cuidados',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: AppColors.primaryDark,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            plant.careInstructions,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.onSurface,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CareCard extends StatelessWidget {
  const _CareCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 4,
          children: [
            Row(
              spacing: 6,
              children: [
                Icon(icon, size: 18, color: AppColors.primaryMedium),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: AppColors.primaryDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
