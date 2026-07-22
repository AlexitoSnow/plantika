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
              decoration: const BoxDecoration(
                color: AppColors.primaryDark,
              ),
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
                const SizedBox(height: 16),

                // Settings Options Menu List
                Material(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      _SettingsMenuItem(
                        icon: Icons.person_outline,
                        title: 'Cuenta y Perfil',
                        onTap: () => context.push(AppRoutes.profileEdit),
                      ),
                      const Divider(
                        height: 1,
                        color: AppColors.primaryLightVariant,
                      ),
                      _SettingsMenuItem(
                        icon: Icons.notifications_none,
                        title: 'Notificaciones',
                        onTap: () {},
                      ),
                      const Divider(
                        height: 1,
                        color: AppColors.primaryLightVariant,
                      ),
                      _SettingsMenuItem(
                        icon: Icons.lock_outline,
                        title: 'Privacidad y Seguridad',
                        onTap: () {},
                      ),
                      const Divider(
                        height: 1,
                        color: AppColors.primaryLightVariant,
                      ),
                      _SettingsMenuItem(
                        icon: Icons.help_outline,
                        title: 'Ayuda y Soporte',
                        onTap: () {},
                      ),
                      const Divider(
                        height: 1,
                        color: AppColors.primaryLightVariant,
                      ),
                      _SettingsMenuItem(
                        icon: Icons.info_outline,
                        title: 'Acerca de Plantika',
                        onTap: () {},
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

class _SettingsMenuItem extends StatelessWidget {
  const _SettingsMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryDark),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: AppColors.primaryDark,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: Colors.grey,
        size: 20,
      ),
      onTap: onTap,
    );
  }
}
