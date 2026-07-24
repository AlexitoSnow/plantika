import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:plantika/core/themes/app_theme.dart';

class CameraBox extends StatelessWidget {
  const CameraBox({
    super.key,
    this.title = 'Apunta a la hoja de tu planta',
    this.analyzeTitle = 'Analizando hojas...',
    required bool cameraInitialized,
    required CameraController? cameraController,
    required bool isAnalyzing,
  }) : _cameraInitialized = cameraInitialized,
       _cameraController = cameraController,
       _isAnalyzing = isAnalyzing;

  final String title;
  final String analyzeTitle;
  final bool _cameraInitialized;
  final CameraController? _cameraController;
  final bool _isAnalyzing;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: .circular(24),
      child: DecoratedBox(
        decoration: const BoxDecoration(color: AppColors.primaryDark),
        child: SizedBox(
          width: .infinity,
          height: 320,
          child: Stack(
            alignment: .center,
            children: [
              if (_cameraInitialized &&
                  _cameraController != null &&
                  _cameraController.value.isInitialized)
                CameraPreview(_cameraController)
              else
                Center(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.onPrimary,
                      fontSize: 14,
                    ),
                  ),
                ),

              // Overlay Box
              Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primaryLight, width: 3),
                  borderRadius: .circular(20),
                ),
              ),

              if (_isAnalyzing)
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: SizedBox.expand(
                    child: Column(
                      mainAxisAlignment: .center,
                      spacing: 16,
                      children: [
                        CircularProgressIndicator(
                          color: AppColors.primaryLight,
                        ),
                        Text(
                          analyzeTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: .bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
