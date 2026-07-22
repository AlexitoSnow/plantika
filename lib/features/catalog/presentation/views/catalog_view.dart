import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:plantika/core/router/app_routes.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/catalog/domain/domain.dart';
import 'package:plantika/features/catalog/presentation/providers/catalog_provider.dart';
import 'package:plantika/features/catalog/presentation/widgets/widgets.dart';

class CatalogView extends ConsumerWidget {
  const CatalogView({super.key, this.isSelecting = false});

  final bool isSelecting;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewMode = ref.watch(catalogViewModeProvider);
    final viewNotifier = ref.read(catalogViewModeProvider.notifier);
    final filteredPlants = ref.watch(filteredCatalogPlantsProvider);
    final searchNotifier = ref.read(catalogSearchProvider.notifier);

    void handlePlantTap(CatalogPlant plant) {
      if (isSelecting) {
        Navigator.pop(context, plant.name);
      } else {
        context.push('${AppRoutes.catalogDetail}/${plant.id}', extra: plant);
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: isSelecting
          ? AppBar(
              backgroundColor: AppColors.primaryDark,
              elevation: 0,
              scrolledUnderElevation: 0,
              leading: const BackButton(color: AppColors.onPrimary),
              title: const Text(
                'Seleccionar Planta',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.onPrimary,
                ),
              ),
            )
          : null,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Header Bar with Title & Search Input
            DecoratedBox(
              decoration: const BoxDecoration(color: AppColors.primaryDark),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    if (!isSelecting)
                      const Text(
                        'Catálogo de Plantas',
                        style: TextStyle(
                          color: AppColors.onPrimary,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            onChanged: (val) => searchNotifier.setSearch(val),
                            decoration: InputDecoration(
                              hintText: 'Buscar plantas...',
                              hintStyle: const TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                              prefixIcon: const Icon(
                                Icons.search,
                                color: Colors.grey,
                              ),
                              filled: true,
                              fillColor: AppColors.surface,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            viewMode == .grid
                                ? Icons.grid_view_outlined
                                : Icons.view_list_outlined,
                            color: AppColors.onPrimary,
                          ),
                          onPressed: () {
                            viewNotifier.setMode(
                              viewMode == .grid ? .list : .grid,
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Visual Legend Row
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Row(
                    spacing: 4,
                    children: [
                      Text('☀️', style: TextStyle(fontSize: 12)),
                      Text(
                        'Luz',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    spacing: 4,
                    children: [
                      Text('💧', style: TextStyle(fontSize: 12)),
                      Text(
                        'Riego',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    spacing: 4,
                    children: [
                      Text('🌡️', style: TextStyle(fontSize: 12)),
                      Text(
                        'Temp',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Main List or Grid Content
            Expanded(
              child: filteredPlants.isEmpty
                  ? const Center(
                      child: Text(
                        'No se encontraron plantas',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : viewMode == CatalogViewMode.list
                  ? ListView.separated(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      itemCount: filteredPlants.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final plant = filteredPlants[index];
                        return PlantListTileItem(
                          plant: plant,
                          onTap: () => handlePlantTap(plant),
                        );
                      },
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.9,
                          ),
                      itemCount: filteredPlants.length,
                      itemBuilder: (context, index) {
                        final plant = filteredPlants[index];
                        return PlantGridCardItem(
                          plant: plant,
                          onTap: () => handlePlantTap(plant),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
