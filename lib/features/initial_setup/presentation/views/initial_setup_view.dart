import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:plantika/core/router/app_routes.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/initial_setup/presentation/providers/initial_setup_provider.dart';

class InitialSetupView extends ConsumerWidget {
  const InitialSetupView({super.key, this.isOnboarding = false});

  final bool isOnboarding;

  static const List<Map<String, String>> availablePlants = [
    {'name': 'Monstera', 'icon': '🪴'},
    {'name': 'Suculenta', 'icon': '🪴'},
    {'name': 'Cactus', 'icon': '🌵'},
    {'name': 'Orquídea', 'icon': '🌸'},
    {'name': 'Pothos', 'icon': '🌿'},
    {'name': 'Helecho', 'icon': '🌿'},
    {'name': 'Pilea', 'icon': '🌱'},
    {'name': 'Enturio', 'icon': '🌺'},
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final setupState = ref.watch(initialSetupProvider);
    final notifier = ref.read(initialSetupProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: isOnboarding ? null : const BackButton(color: AppColors.onPrimary),
        title: const Text(
          'Preferencias',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.onPrimary,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 16,
            children: [
              // Care Reminders Container
              DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 16,
                    children: [
                      const Row(
                        spacing: 8,
                        children: [
                          Text('⏰', style: TextStyle(fontSize: 18)),
                          Text(
                            'Recordatorios de cuidado',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ],
                      ),

                      // Watering Reminder Switch + Slider
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              const Row(
                                spacing: 6,
                                children: [
                                  Text('💧', style: TextStyle(fontSize: 16)),
                                  Text(
                                    'Riego',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),
                                ],
                              ),
                              Switch(
                                value: setupState.wateringReminderEnabled,
                                onChanged: (val) => notifier
                                    .setWateringEnabled(enabled: val),
                                activeThumbColor: AppColors.primaryDark,
                              ),
                            ],
                          ),
                          if (setupState.wateringReminderEnabled) ...[
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Cada ${setupState.wateringDays.toInt()} días',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                const Text(
                                  '1 — 14 días',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            Slider(
                              value: setupState.wateringDays,
                              min: 1,
                              max: 14,
                              activeColor: AppColors.primaryDark,
                              onChanged: (val) =>
                                  notifier.setWateringDays(val),
                            ),
                          ],
                        ],
                      ),

                      // Fertilizer Reminder Switch + Slider
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              const Row(
                                spacing: 6,
                                children: [
                                  Text('🌱', style: TextStyle(fontSize: 16)),
                                  Text(
                                    'Abono',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),
                                ],
                              ),
                              Switch(
                                value: setupState.fertilizerReminderEnabled,
                                onChanged: (val) => notifier
                                    .setFertilizerEnabled(enabled: val),
                                activeThumbColor: AppColors.primaryDark,
                              ),
                            ],
                          ),
                          if (setupState.fertilizerReminderEnabled) ...[
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Cada ${setupState.fertilizerDays.toInt()} días',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                const Text(
                                  '7 — 30 días',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            Slider(
                              value: setupState.fertilizerDays,
                              min: 7,
                              max: 30,
                              activeColor: AppColors.primaryDark,
                              onChanged: (val) =>
                                  notifier.setFertilizerDays(val),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Confirm Action Button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Preferencias guardadas'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    if (isOnboarding) {
                      context.go(AppRoutes.garden);
                    } else {
                      Navigator.of(context).maybePop();
                    }
                  },
                  child: const Text(
                    'Confirmar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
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
