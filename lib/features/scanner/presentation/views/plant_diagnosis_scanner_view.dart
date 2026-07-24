import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:plantika/core/router/app_routes.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/market/presentation/providers/market_provider.dart';
import 'package:plantika/features/scanner/presentation/widgets/widgets.dart';

class PlantDiagnosisScannerView extends StatefulWidget {
  const PlantDiagnosisScannerView({super.key});

  @override
  State<PlantDiagnosisScannerView> createState() =>
      _PlantDiagnosisScannerViewState();
}

class _PlantDiagnosisScannerViewState extends State<PlantDiagnosisScannerView> {
  CameraController? _cameraController;
  bool _isAnalyzing = false;
  bool _isSuccess = false;
  bool _cameraInitialized = false;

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
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _startDiagnosis() async {
    setState(() {
      _isAnalyzing = true;
      _isSuccess = false;
    });

    await Future<void>.delayed(const Duration(seconds: 3));

    if (mounted) {
      setState(() {
        _isAnalyzing = false;
        _isSuccess = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const BackButton(color: AppColors.onPrimary),
        title: const Text(
          'Diagnóstico de Planta',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.onPrimary,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 20,
                children: [
                  CameraBox(
                    cameraInitialized: _cameraInitialized,
                    cameraController: _cameraController,
                    isAnalyzing: _isAnalyzing,
                  ),

                  // Action Button
                  if (!_isAnalyzing && !_isSuccess)
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _startDiagnosis,
                        icon: const Icon(Icons.search),
                        label: const Text(
                          'Diagnosticar mi planta',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                  // Result Card
                  if (_isSuccess) ...[
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.amber, width: 2),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          spacing: 12,
                          children: [
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 8,
                              children: [
                                Icon(
                                  Icons.warning_amber_rounded,
                                  color: Colors.amber,
                                  size: 28,
                                ),
                                Text(
                                  'Diagnóstico: Falta de luz',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                              ],
                            ),
                            const Text(
                              'Se detectaron hojas descoloridas y tallos caídos. Coloca tu planta cerca de una ventana con luz indirecta.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.onSurface,
                              ),
                            ),
                            const SizedBox(height: 4),
                            SizedBox(
                              width: double.infinity,
                              height: 44,
                              child: OutlinedButton(
                                onPressed: () =>
                                    setState(() => _isSuccess = false),
                                child: const Text('Escanear otra hoja'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Cross-feature Integration: Recommended Products Section
                    Column(
                      crossAxisAlignment: .start,
                      spacing: 12,
                      children: [
                        const Text(
                          'Productos que te pueden ayudar',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryDark,
                          ),
                        ),
                        SizedBox(
                          height: 200,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: 3,
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final product = mockMarketProducts[index + 3];
                              return GestureDetector(
                                onTap: () => context.push(
                                  AppRoutes.checkout,
                                  extra: product,
                                ),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: .circular(16),
                                  ),
                                  child: SizedBox(
                                    width: 150,
                                    child: Padding(
                                      padding: const .all(12.0),
                                      child: Column(
                                        mainAxisSize: .min,
                                        children: [
                                          Image.asset(
                                            product.imageUrl,
                                            fit: .contain,
                                          ),
                                          Column(
                                            mainAxisSize: .min,
                                            children: [
                                              Text(
                                                product.title,
                                                maxLines: 1,
                                                overflow: .ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: .bold,
                                                  color: AppColors.primaryDark,
                                                ),
                                              ),
                                              Text(
                                                '\$${product.price.toStringAsFixed(0)}',
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: .bold,
                                                  color: AppColors.primaryDark,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
