import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:plantika/core/router/app_routes.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/settings/presentation/providers/settings_provider.dart';

class SettingsView extends ConsumerWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Header Bar
            DecoratedBox(
              decoration: const BoxDecoration(color: AppColors.primaryDark),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Row(
                  children: const [
                    Text(
                      'Ajustes',
                      style: TextStyle(
                        color: AppColors.onPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Profile Header Card
                  GestureDetector(
                    onTap: () => context.push(AppRoutes.profileEdit),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          spacing: 16,
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: AppColors.primaryDark,
                              child: Text(
                                profile.name.trim().isNotEmpty
                                    ? profile.name.trim()[0].toUpperCase()
                                    : 'U',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.onPrimary,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        profile.name.trim().isNotEmpty
                                            ? profile.name.trim()
                                            : 'Usuario',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: AppColors.primaryDark,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryLight,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: const Text(
                                          'PREMIUM',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.primaryDark,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    profile.email.trim().isNotEmpty
                                        ? profile.email.trim()
                                        : 'Sin correo registrado',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right,
                              color: AppColors.primaryDark,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const .symmetric(horizontal: 16, vertical: 16.0),
                    child: Column(
                      spacing: 16.0,
                      crossAxisAlignment: .stretch,
                      children: [
                        // Premium Card
                        _PlanCard(
                          title: 'Tu Plan Premium Actual',
                          titleColor: Colors.amber,
                          borderColor: Colors.amber.withValues(alpha: 0.5),
                          backgroundColor: AppColors.surface,
                          benefits: const [
                            '🪴 Plantas ilimitadas en tu jardín',
                            '🤖 10 consultas a plantika bot al mes',
                            '✨ Diagnóstico por IA avanzado',
                            '🛡️ Soporte prioritario',
                            '🚫 Sin anuncios',
                          ],
                          isCurrent: true,
                        ),

                        // Freemium Card
                        _PlanCard(
                          title: 'Plan Freemium',
                          titleColor: Colors.grey,
                          borderColor: Colors.grey,
                          backgroundColor: AppColors.primaryLightVariant
                              .withValues(alpha: 0.2),
                          benefits: const [
                            '🪴 1 planta en el jardín',
                            '🤖 3 consultas a plantika bot al mes',
                            '✨ Diagnóstico básico',
                            '🔔 Recordatorios simples',
                          ],
                          isCurrent: false,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.titleColor,
    required this.borderColor,
    required this.backgroundColor,
    required this.benefits,
    required this.isCurrent,
  });

  final String title;
  final Color titleColor;
  final Color borderColor;
  final Color backgroundColor;
  final List<String> benefits;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderColor, width: 2),
        boxShadow: isCurrent
            ? [
                BoxShadow(
                  color: Colors.amber.withValues(alpha: 0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ]
            : [],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: .bold,
                    color: titleColor,
                  ),
                ),
                const Spacer(),
                if (isCurrent)
                  Container(
                    padding: const .symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'ACTIVO',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            ...benefits.map(
              (benefit) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        benefit,
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppColors.primaryDark,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
