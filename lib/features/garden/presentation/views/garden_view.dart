import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:plantika/core/router/app_routes.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/garden/presentation/providers/garden_provider.dart';
import 'package:plantika/features/garden/presentation/widgets/widgets.dart';

class GardenView extends ConsumerWidget {
  const GardenView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plantsAsync = ref.watch(myPlantsProvider);
    final selectedId = ref.watch(selectedPlantIdProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          'Plantika',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.onPrimary,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () => context.push(AppRoutes.notifications),
            icon: const Icon(
              Icons.notifications_none,
              color: AppColors.onPrimary,
            ),
          ),
        ],
      ),
      body: plantsAsync.when(
        data: (plants) {
          final selectedPlant = plants.firstWhere(
            (p) => p.id == selectedId,
            orElse: () => plants.first,
          );

          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 80),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 16,
                  children: [


                    // Horizontal Plant Carousel
                    SizedBox(
                      height: 110,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: plants.length + 1,
                        itemBuilder: (context, index) {
                          if (index == plants.length) {
                            return AddPlantCard(
                              onTap: () => context.push(AppRoutes.addCustomPlant),
                            );
                          }
                          final plant = plants[index];
                          return PlantCard(
                            plant: plant,
                            isSelected: plant.id == selectedPlant.id,
                            onTap: () {
                              ref
                                  .read(selectedPlantIdProvider.notifier)
                                  .select(plant.id);
                            },
                          );
                        },
                      ),
                    ),

                    // Selected Plant Detail Card
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 16,
                            children: [
                              Row(
                                spacing: 12,
                                children: [
                                  Text(
                                    selectedPlant.imageUrl,
                                    style: const TextStyle(fontSize: 40),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${selectedPlant.name} (${selectedPlant.scientificName})',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                            color: AppColors.primaryDark,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                spacing: 8,
                                children: [
                                  DetailMetricChip(
                                    icon: const Icon(
                                      Icons.favorite_outline,
                                      color: AppColors.primaryDark,
                                    ),
                                    title: '${selectedPlant.healthPercentage}%',
                                    subtitle: 'Salud',
                                  ),
                                  DetailMetricChip(
                                    icon: const Icon(
                                      Icons.wb_sunny_outlined,
                                      color: AppColors.primaryDark,
                                    ),
                                    title: selectedPlant.lightRequirement,
                                    subtitle: '',
                                  ),
                                  DetailMetricChip(
                                    icon: const Icon(
                                      Icons.thermostat_outlined,
                                      color: AppColors.primaryDark,
                                    ),
                                    title: selectedPlant.temperature,
                                    subtitle: 'Temp',
                                  ),
                                ],
                              ),
                              HealthIndicator(
                                percentage: selectedPlant.healthPercentage,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),



                    // Quick Diagnostic Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: QuickDiagnosticCard(
                        diagnostics: selectedPlant.quickDiagnostics,
                      ),
                    ),

                    // Care Recommendations Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: CareRecommendationsCard(
                        recommendations: selectedPlant.careRecommendations,
                      ),
                    ),
                  ],
                ),
              ),

              // Floating Bot Button
              Positioned(
                bottom: 16,
                right: 16,
                child: FloatingActionButton(
                  onPressed: () => context.push(AppRoutes.bot),
                  backgroundColor: AppColors.primaryLight,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(
                      color: AppColors.primaryDark,
                      width: 2,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(
                      'assets/icons/icon.png',
                      width: 32,
                      height: 32,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
