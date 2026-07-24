import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/scanner/domain/domain.dart';
import 'package:plantika/features/scanner/presentation/providers/scanner_provider.dart';
import 'package:plantika/features/scanner/presentation/widgets/widgets.dart';

class ScannerView extends ConsumerStatefulWidget {
  const ScannerView({super.key});

  @override
  ConsumerState<ScannerView> createState() => _ScannerViewState();
}

class _ScannerViewState extends ConsumerState<ScannerView> {
  bool _cameraInitialized = false;
  CameraController? _cameraController;
  bool isAnalyzing = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isNotEmpty) {
        final backCamera = cameras.firstWhere(
          (camera) => camera.lensDirection == CameraLensDirection.back,
          orElse: () => cameras.first,
        );
        _cameraController = CameraController(
          backCamera,
          ResolutionPreset.medium,
          enableAudio: false,
        );
        await _cameraController!.initialize();
        if (mounted) {
          setState(() {
            _cameraInitialized = true;
          });
        }
      }
    } catch (_) {
      // Fallback if web/environment camera is unavailable
    }
  }

  @override
  Widget build(BuildContext context) {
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
          crossAxisAlignment: .start,
          spacing: 16,
          children: [
            const SizedBox(height: 8),
            // Content Area
            Padding(
              padding: const .symmetric(horizontal: 16),
              child: Column(
                spacing: 16,
                children: [
                  CameraBox(
                    cameraInitialized: _cameraInitialized,
                    cameraController: _cameraController,
                    isAnalyzing: isAnalyzing,
                    title: 'Busca un lugar para escanear',
                    analyzeTitle: 'Analizando la zona...',
                  ),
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
                          const Text('🌵', style: TextStyle(fontSize: 36)),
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
                          backgroundColor: AppColors.primaryMedium.withValues(
                            alpha: 0.6,
                          ),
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
