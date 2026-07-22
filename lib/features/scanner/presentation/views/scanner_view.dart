import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/scanner/domain/domain.dart';
import 'package:plantika/features/scanner/presentation/providers/scanner_provider.dart';
import 'package:plantika/features/scanner/presentation/widgets/widgets.dart';

class ScannerView extends ConsumerWidget {
  const ScannerView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(scannerProvider);
    final notifier = ref.read(scannerProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const BackButton(color: AppColors.onPrimary),
        title: const Text(
          'Escáner de Zona',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.onPrimary,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            const SizedBox(height: 8),
            // Content Area
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                spacing: 16,
                children: [
                  // Camera Box Container
                  ScanCameraBox(state: state),

                  // Target Plant Info Box
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        spacing: 12,
                        children: [
                          const Text(
                            '🌵',
                            style: TextStyle(fontSize: 36),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  state.plantName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                                const Text(
                                  'Cactaceae',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Row(
                                  spacing: 8,
                                  children: [
                                    Text(
                                      '☀️ Sol directo',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: AppColors.primaryMedium,
                                      ),
                                    ),
                                    Text(
                                      '·',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                    Text(
                                      '💧 Riego mínimo',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: AppColors.primaryMedium,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Action Button or Scanning Indicator
                  if (state.status == ScanStateStatus.initial) ...[
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () => notifier.startScan(),
                        icon: const Text('📷', style: TextStyle(fontSize: 18)),
                        label: const Text(
                          'Escanear esta zona',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ] else if (state.status == ScanStateStatus.scanning) ...[
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              AppColors.primaryMedium.withValues(alpha: 0.6),
                        ),
                        child: const Text(
                          'Escaneando zona...',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Column(
                      spacing: 6,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Analizando luz, humedad y espacio...',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryDark,
                              ),
                            ),
                            Text(
                              '${state.progress}%',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryDark,
                              ),
                            ),
                          ],
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: state.progress / 100.0,
                            minHeight: 10,
                            backgroundColor: AppColors.surface,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              AppColors.primaryDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ] else if (state.status == ScanStateStatus.success) ...[
                    ScanResultCard(state: state),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(16),
                        child: Row(
                          spacing: 10,
                          children: [
                            Text('🌵', style: TextStyle(fontSize: 24)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'RECOMENDACIÓN PARA CACTUS',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Esta zona recibe excelente luz solar directa durante el día.',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton(
                        onPressed: () => notifier.reset(),
                        child: const Text('Volver a escanear'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
