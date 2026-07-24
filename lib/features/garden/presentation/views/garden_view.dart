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
        title: Row(
          spacing: 4.0,
          children: [
            const Text(
              'Plantika',
              style: TextStyle(fontWeight: .bold, color: AppColors.onPrimary),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: .circular(8),
              ),
              child: Padding(
                padding: const .symmetric(horizontal: 6, vertical: 2),
                child: const Text(
                  'PREMIUM',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ),
          ],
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
                padding: const .only(bottom: 80.0, top: 16.0),
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 16,
                  children: [
                    // Horizontal Plant Carousel
                    SizedBox(
                      height: 110,
                      child: ListView.builder(
                        scrollDirection: .horizontal,
                        padding: const .symmetric(horizontal: 16),
                        itemCount: plants.length + 1,
                        itemBuilder: (context, index) {
                          if (index == plants.length) {
                            return AddPlantCard(
                              onTap: () =>
                                  context.push(AppRoutes.addCustomPlant),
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
                      padding: const .symmetric(horizontal: 16),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: .circular(20),
                        ),
                        child: Padding(
                          padding: const .all(16),
                          child: Column(
                            crossAxisAlignment: .start,
                            spacing: 16,
                            children: [
                              Row(
                                spacing: 12,
                                children: [
                                  Image.asset(
                                    selectedPlant.imageUrl,
                                    height: 64,
                                    width: 64,
                                    fit: .cover,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: .start,
                                      children: [
                                        Text(
                                          '${selectedPlant.name} (${selectedPlant.scientificName})',
                                          style: const TextStyle(
                                            fontWeight: .bold,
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
                child: _AnimatedPremiumFAB(
                  onPressed: () => context.push(AppRoutes.bot),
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

class _AnimatedPremiumFAB extends StatefulWidget {
  const _AnimatedPremiumFAB({required this.onPressed});
  final VoidCallback onPressed;

  @override
  State<_AnimatedPremiumFAB> createState() => _AnimatedPremiumFABState();
}

class _AnimatedPremiumFABState extends State<_AnimatedPremiumFAB>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.greenAccent.withOpacity(0.6),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
              ],
              gradient: SweepGradient(
                colors: const [
                  Colors.transparent,
                  Colors.greenAccent,
                  Colors.transparent,
                ],
                stops: const [0.0, 0.5, 1.0],
                transform: GradientRotation(
                  _controller.value * 2 * 3.1415926535,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryLight,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(35),
                  child: Image.asset(
                    'assets/icons/icon.png',
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
