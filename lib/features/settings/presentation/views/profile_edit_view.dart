import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/settings/domain/domain.dart';
import 'package:plantika/features/settings/presentation/providers/settings_provider.dart';

class ProfileEditView extends ConsumerStatefulWidget {
  const ProfileEditView({super.key});

  @override
  ConsumerState<ProfileEditView> createState() => _ProfileEditViewState();
}

class _ProfileEditViewState extends ConsumerState<ProfileEditView> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _ageController;
  bool _isSaved = false;

  static const List<Map<String, String>> favoritePlantOptions = [
    {'name': 'Monstera', 'icon': '🪴'},
    {'name': 'Orquídea', 'icon': '🌸'},
    {'name': 'Pothos', 'icon': '🌿'},
    {'name': 'Cactus', 'icon': '🌵'},
  ];

  static const List<String> locationOptions = [
    'El parque (Guayaquil - Guayas)',
    'Jardín Principal (Quito - Pichincha)',
    'Balcón (Cuenca - Azuay)',
  ];

  @override
  void initState() {
    super.initState();
    final profile = ref.read(profileProvider);
    _nameController = TextEditingController(text: profile.name);
    _emailController = TextEditingController(text: profile.email);
    _ageController = TextEditingController(text: profile.age.toString());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _handleSave() {
    final notifier = ref.read(profileProvider.notifier);
    notifier.updateName(_nameController.text);
    notifier.updateEmail(_emailController.text);
    final ageVal = int.tryParse(_ageController.text);
    if (ageVal != null) {
      notifier.updateAge(ageVal);
    }

    setState(() {
      _isSaved = true;
    });

    Future<void>.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isSaved = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileProvider);
    final notifier = ref.read(profileProvider.notifier);

    // Synchronize controllers if the provider changed externally (e.g. from onboarding)
    ref.listen<UserProfile>(profileProvider, (previous, next) {
      if (previous?.name != next.name && _nameController.text != next.name) {
        _nameController.text = next.name;
      }
      if (previous?.email != next.email && _emailController.text != next.email) {
        _emailController.text = next.email;
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const BackButton(color: AppColors.onPrimary),
        title: const Text(
          'Cuenta y Perfil',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.onPrimary,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 16,
                children: [
                  // Profile Avatar
                  CircleAvatar(
                    radius: 44,
                    backgroundColor: AppColors.primaryDark,
                    child: Text(
                      profile.name.trim().isNotEmpty
                          ? profile.name.trim()[0].toUpperCase()
                          : 'U',
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),

                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            profile.name.trim().isNotEmpty
                                ? profile.name.trim()
                                : 'Usuario',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryDark,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight,
                              borderRadius: BorderRadius.circular(8),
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
                            : 'Sin correo registrado · Miembro desde 2024',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  // Full Name Card
                  _FormSectionCard(
                    title: 'NOMBRE COMPLETO',
                    child: TextField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        hintText: profile.name.isEmpty ? 'Ej. Ana García' : null,
                        filled: true,
                        fillColor:
                            AppColors.primaryLightVariant.withValues(alpha: 0.3),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  // Email Card
                  _FormSectionCard(
                    title: 'CORREO ELECTRÓNICO',
                    child: TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: profile.email.isEmpty ? 'Ej. ana@plantika.com' : null,
                        filled: true,
                        fillColor:
                            AppColors.primaryLightVariant.withValues(alpha: 0.3),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  // Age Card
                  _FormSectionCard(
                    title: 'EDAD',
                    child: TextField(
                      controller: _ageController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor:
                            AppColors.primaryLightVariant.withValues(alpha: 0.3),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  // Preset Location Selector
                  _FormSectionCard(
                    title: 'UBICACIÓN PREESTABLECIDA',
                    child: DropdownButtonFormField<String>(
                      initialValue: locationOptions.contains(profile.location) ? profile.location : null,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor:
                            AppColors.primaryLightVariant.withValues(alpha: 0.3),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      items: locationOptions.map((loc) {
                        return DropdownMenuItem(
                          value: loc,
                          child: Text(
                            loc,
                            style: const TextStyle(fontSize: 13),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) notifier.updateLocation(val);
                      },
                    ),
                  ),

                  // Preferred Payment Method Selector
                  _FormSectionCard(
                    title: 'FORMA DE PAGO PREFERIDA',
                    child: Row(
                      spacing: 12,
                      children: [
                        Expanded(
                          child: ChoiceChip(
                            avatar: const Text('💵'),
                            label: const Text('Efectivo'),
                            selected: profile.paymentMethod == 'Efectivo',
                            onSelected: (_) =>
                                notifier.updatePaymentMethod('Efectivo'),
                            selectedColor: AppColors.primaryDark,
                            backgroundColor: AppColors.primaryLightVariant
                                .withValues(alpha: 0.4),
                            labelStyle: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: profile.paymentMethod == 'Efectivo'
                                  ? AppColors.onPrimary
                                  : AppColors.primaryDark,
                            ),
                          ),
                        ),
                        Expanded(
                          child: ChoiceChip(
                            avatar: const Text('💳'),
                            label: const Text('Transaccional'),
                            selected: profile.paymentMethod == 'Transaccional',
                            onSelected: (_) =>
                                notifier.updatePaymentMethod('Transaccional'),
                            selectedColor: AppColors.primaryDark,
                            backgroundColor: AppColors.primaryLightVariant
                                .withValues(alpha: 0.4),
                            labelStyle: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: profile.paymentMethod == 'Transaccional'
                                  ? AppColors.onPrimary
                                  : AppColors.primaryDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Favorite Plants Multi-select Chips
                  _FormSectionCard(
                    title: 'PLANTA FAVORITA',
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: favoritePlantOptions.map((plant) {
                        final isSelected =
                            profile.favoritePlants.contains(plant['name']);

                        return ChoiceChip(
                          avatar: Text(plant['icon']!),
                          label: Text(plant['name']!),
                          selected: isSelected,
                          onSelected: (_) {
                            notifier.toggleFavoritePlant(plant['name']!);
                          },
                          selectedColor: AppColors.primaryDark,
                          backgroundColor: AppColors.primaryLightVariant
                              .withValues(alpha: 0.4),
                          labelStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? AppColors.onPrimary
                                : AppColors.primaryDark,
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  // Save Action Button
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _handleSave,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isSaved
                            ? const Color(0xFF00C853)
                            : AppColors.primaryDark,
                      ),
                      child: Text(
                        _isSaved ? '¡Guardado! ✓' : 'Guardar cambios',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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

class _FormSectionCard extends StatelessWidget {
  const _FormSectionCard({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDark,
                letterSpacing: 1.1,
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}
