import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';
import 'package:plantika/core/router/app_routes.dart';
import 'package:plantika/core/themes/app_theme.dart';

class IntroView extends StatefulWidget {
  const IntroView({super.key});

  @override
  State<IntroView> createState() => _IntroViewState();
}

class _IntroViewState extends State<IntroView> {
  static const _source = 'assets/intro';
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<_IntroPageData> _pages = [
    const _IntroPageData(
      source: '$_source/test.webp',
      title: 'Test de Planta',
      description:
          'Descubre tu planta ideal con un rápido quiz. Encuentra la compañera perfecta para tu estilo de vida.',
    ),
    const _IntroPageData(
      source: '$_source/assistant.webp',
      title: 'Asistente Inteligente',
      description:
          'Diagnostica enfermedades con fotos y resuelve tus dudas con nuestra IA experta en cuidado vegetal.',
    ),
    const _IntroPageData(
      source: '$_source/garden.webp',
      title: 'Mi Jardín',
      description:
          'Lleva el inventario de tu colección y recibe recordatorios y detalles específicos de cada planta.',
    ),
    const _IntroPageData(
      source: '$_source/catalog.webp',
      title: 'Catálogo Local',
      description:
          'Explora especies de tu zona con recomendaciones basadas en el tiempo, dinero y paciencia que requieren.',
    ),
    const _IntroPageData(
      source: '$_source/finder.webp',
      title: 'Localizador Inmersivo',
      description:
          'Visualiza cómo luciría una planta en tu espacio usando la cámara antes de decidirte a comprarla.',
    ),
    const _IntroPageData(
      source: '$_source/market.webp',
      title: 'Marketplace',
      description:
          'Encuentra tiendas locales e insumos cerca de ti, sin tener que salir de casa ni perder el tiempo.',
    ),
    const _IntroPageData(
      source: '$_source/community.webp',
      title: 'Comunidad',
      description:
          'Conecta, comparte ideas y aprende con otros amantes de la botánica en un espacio diseñado para humanos.',
    ),
  ];

  @override
  void initState() {
    super.initState();
  }

  bool _isPreloaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isPreloaded) {
      _isPreloaded = true;
      _preloadAssets();
    }
  }

  Future<void> _preloadAssets() async {
    for (final page in _pages) {
      await precacheImage(AssetImage(page.source), context);
    }
    FlutterNativeSplash.remove();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _previousPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _nextPage() {
    if (_currentIndex < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finishIntro();
    }
  }

  void _finishIntro() {
    context.go(AppRoutes.welcome);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Stack(
        children: [
          // 1. PageView for Image and Text
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final page = _pages[index];
              return Stack(
                children: [
                  // Full Bleed Image Top
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: height * 0.6,
                    child: Image.asset(page.source, fit: BoxFit.cover),
                  ),

                  // Top Gradient for Skip Button Legibility
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: 120,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.4),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Bottom Rounded Card
                  Positioned(
                    top: height * 0.55, // Overlaps the image slightly
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(32, 48, 32, 100),
                      decoration: const BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(40),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            page.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: AppColors.primaryDark,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            page.description,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.onSurface.withOpacity(0.7),
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          // 2. Skip Button
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 16, top: 8),
                child: TextButton(
                  onPressed: _finishIntro,
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.2),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'OMITIR',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // 3. Static Bottom Controls (Indicators & Navigation)
          Positioned(
            left: 24,
            right: 24,
            bottom: 40,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentIndex > 0)
                  ElevatedButton(
                    onPressed: _previousPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.background,
                      foregroundColor: AppColors.primaryDark,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'ATRÁS',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                else
                  const SizedBox(width: 80),

                // Page Indicators
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    _pages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(right: 6),
                      height: 8,
                      width: _currentIndex == index ? 24 : 8,
                      decoration: BoxDecoration(
                        color: _currentIndex == index
                            ? AppColors.primaryDark
                            : AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),

                // Next / Start Button
                ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    elevation: 4,
                    shadowColor: AppColors.primaryDark.withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    _currentIndex == _pages.length - 1
                        ? 'COMENZAR'
                        : 'SIGUIENTE',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IntroPageData {
  const _IntroPageData({
    required this.source,
    required this.title,
    required this.description,
  });

  final String source;
  final String title;
  final String description;
}
