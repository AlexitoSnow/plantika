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

class BotView extends ConsumerStatefulWidget {
  const BotView({super.key});

  @override
  ConsumerState<BotView> createState() => _BotViewState();
}

class _BotViewState extends ConsumerState<BotView> {
  String? _selectedPlantName;

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(botChatProvider);
    final plantsAsync = ref.watch(myPlantsProvider);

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
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  children: [
                    const SizedBox(height: 8),

                    // Floating Mascot (Pet) Animation - Enlarged RPG Style
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: 10),
                      duration: const Duration(milliseconds: 1500),
                      curve: Curves.easeInOut,
                      builder: (context, value, child) {
                        return Transform.translate(
                          offset: Offset(0, value),
                          child: child,
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryDark.withValues(alpha: 0.15),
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
                          const Divider(color: AppColors.primaryLight, height: 16),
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
                            onPressed: () => context.push(AppRoutes.diagnosisScanner),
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
                ref.read(botChatProvider.notifier).sendMessage(
                      text,
                      selectedPlant: _selectedPlantName,
                    );
              },
            ),
          ],
        ),
      ),
    );
  }
}
