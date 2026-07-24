import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:plantika/core/router/app_routes.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/bot/domain/domain.dart';
import 'package:plantika/features/bot/presentation/providers/bot_provider.dart';
import 'package:plantika/features/bot/presentation/widgets/widgets.dart';
import 'package:plantika/features/garden/presentation/providers/garden_provider.dart';
import 'package:flutter_tts/flutter_tts.dart';

class BotView extends ConsumerStatefulWidget {
  const BotView({super.key});

  @override
  ConsumerState<BotView> createState() => _BotViewState();
}

class _BotViewState extends ConsumerState<BotView>
    with TickerProviderStateMixin {
  String? _selectedPlantName;
  final FlutterTts _flutterTts = FlutterTts();
  String? _lastSpokenMessageId;
  late final AnimationController _jumpController;

  @override
  void initState() {
    super.initState();
    _jumpController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _initTts();
  }

  String _stripEmojis(String text) {
    return text.replaceAll(
      RegExp(r'[^\p{L}\p{N}\p{P}\p{Z}]', unicode: true),
      '',
    );
  }

  Future<void> _initTts() async {
    try {
      final languages = await _flutterTts.getLanguages;
      String? targetLang;
      if (languages is List) {
        final langList = languages.map((e) => e.toString()).toList();
        if (langList.contains("es-ES")) {
          targetLang = "es-ES";
        } else if (langList.contains("es-MX")) {
          targetLang = "es-MX";
        } else if (langList.contains("es-US")) {
          targetLang = "es-US";
        } else {
          try {
            targetLang = langList.firstWhere((l) => l.startsWith("es"));
          } catch (_) {
            targetLang = null;
          }
        }
      }

      if (targetLang != null && targetLang.isNotEmpty) {
        await _flutterTts.setLanguage(targetLang);
      } else {
        await _flutterTts.setLanguage("es-ES"); // Fallback
      }

      await _flutterTts.setPitch(1.3);
      // En la web, las velocidades muy lentas a veces fallan o suenan extraño. 0.8 es más seguro.
      await _flutterTts.setSpeechRate(0.8);

      _flutterTts.setStartHandler(() {
        if (mounted) {
          _jumpController.repeat(reverse: true);
        }
      });

      _flutterTts.setCompletionHandler(() {
        if (mounted) {
          _jumpController.animateTo(
            0,
            duration: const Duration(milliseconds: 200),
          );
        }
      });

      _flutterTts.setCancelHandler(() {
        if (mounted) {
          _jumpController.animateTo(
            0,
            duration: const Duration(milliseconds: 200),
          );
        }
      });

      final messages = ref.read(botChatProvider);
      if (messages.isNotEmpty) {
        final welcomeMsg = messages.first;
        if (welcomeMsg.sender == MessageSender.bot) {
          _lastSpokenMessageId = welcomeMsg.id;
          await _flutterTts.stop();
          await _flutterTts.speak(_stripEmojis(welcomeMsg.text));
        }
      }
    } catch (e) {
      debugPrint("Error initializing TTS: $e");
    }
  }

  @override
  void dispose() {
    _jumpController.dispose();
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(botChatProvider);
    final plantsAsync = ref.watch(myPlantsProvider);

    // Escuchar cambios en el chat para reproducir la voz
    ref.listen(botChatProvider, (previous, next) async {
      final latestBotMessage = next.lastWhere(
        (m) => m.sender == MessageSender.bot,
        orElse: () => next.last,
      );

      // Reproducir mensaje en voz alta si es nuevo y no está escribiendo (justo cuando empieza la animación)
      if (!latestBotMessage.isTyping &&
          _lastSpokenMessageId != latestBotMessage.id) {
        _lastSpokenMessageId = latestBotMessage.id;
        await _flutterTts.stop();
        await _flutterTts.speak(_stripEmojis(latestBotMessage.text));
      }
    });

    final plants = plantsAsync.asData?.value ?? [];

    // Initialize selected plant if not explicitly set by user
    if (_selectedPlantName == null && plants.isNotEmpty) {
      _selectedPlantName = plants.first.name;
    }

    // Get latest bot message or fallback
    final latestBotMessage = messages.lastWhere(
      (m) => m.sender == MessageSender.bot,
      orElse: () => messages.last,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const BackButton(color: AppColors.onPrimary),
        title: const Text(
          'Plantika Bot',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.onPrimary,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 8),

                    // Mascot (Pet) Animation - Jumping when talking
                    AnimatedBuilder(
                      animation: _jumpController,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, -20.0 * _jumpController.value),
                          child: child,
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryDark.withValues(
                                alpha: 0.15,
                              ),
                              blurRadius: 24,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(140),
                          child: Image.asset(
                            'assets/icons/icon.png',
                            width: 280,
                            height: 280,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // RPG Dialog Box
                    Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 120),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.primaryDark,
                          width: 3.5,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Text(
                                '🌿 Plantika',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: AppColors.primaryDark,
                                ),
                              ),
                            ],
                          ),
                          const Divider(
                            color: AppColors.primaryLight,
                            height: 16,
                          ),
                          if (latestBotMessage.isTyping)
                            const Text(
                              'Escribiendo...',
                              style: TextStyle(
                                fontSize: 16,
                                fontStyle: FontStyle.italic,
                                color: Colors.grey,
                              ),
                            )
                          else
                            AnimatedTextKit(
                              key: ValueKey(latestBotMessage.id),
                              isRepeatingAnimation: false,
                              animatedTexts: [
                                TyperAnimatedText(
                                  latestBotMessage.text,
                                  speed: const Duration(milliseconds: 30),
                                  textStyle: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    height: 1.4,
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // RPG Action Chips Quick Options
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 10,
                        children: [
                          ActionChip(
                            avatar: const Text('🔍'),
                            label: const Text('Diagnosticar mi planta'),
                            backgroundColor: AppColors.surface,
                            labelStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: AppColors.primaryDark,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: const BorderSide(
                                color: AppColors.primaryDark,
                                width: 1.5,
                              ),
                            ),
                            onPressed: () =>
                                context.push(AppRoutes.diagnosisScanner),
                          ),
                          ActionChip(
                            avatar: const Text('🏡'),
                            label: const Text('Escanear zona'),
                            backgroundColor: AppColors.surface,
                            labelStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: AppColors.primaryDark,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: const BorderSide(
                                color: AppColors.primaryDark,
                                width: 1.5,
                              ),
                            ),
                            onPressed: () => context.push(AppRoutes.scanner),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Chat Input Field with Integrated Plant Selector
            ChatInputField(
              plants: plants.map((p) => p.name).toList(),
              selectedPlantName: _selectedPlantName,
              onPlantChanged: (newPlant) {
                setState(() {
                  _selectedPlantName = newPlant;
                });
              },
              onSend: (text) {
                _flutterTts
                    .stop(); // Cancelar voz cuando el usuario manda un mensaje
                ref
                    .read(botChatProvider.notifier)
                    .sendMessage(text, selectedPlant: _selectedPlantName);
              },
            ),
          ],
        ),
      ),
    );
  }
}
