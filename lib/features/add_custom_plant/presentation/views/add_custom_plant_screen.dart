import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:plantika/core/router/app_routes.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/catalog/catalog.dart';

class AddCustomPlantScreen extends ConsumerStatefulWidget {
  const AddCustomPlantScreen({super.key});

  @override
  ConsumerState<AddCustomPlantScreen> createState() =>
      _AddCustomPlantScreenState();
}

class _AddCustomPlantScreenState extends ConsumerState<AddCustomPlantScreen> {
  final TextEditingController _nicknameController = TextEditingController();
  String _selectedSpecies = 'Monstera Deliciosa';
  String _selectedSize = 'Mediana';

  static const List<String> _sizes = ['Pequeña', 'Mediana', 'Grande'];

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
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
          'Registrar mi planta',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.onPrimary,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 20,
            children: [
              // Photo picker circular container
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Simulador: Foto seleccionada'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: CircleAvatar(
                  radius: 48,
                  backgroundColor: AppColors.primaryLightVariant,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.camera_alt,
                        color: AppColors.primaryDark,
                        size: 28,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Añadir foto',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Form fields card
              DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 16,
                    children: [
                      // Nickname TextField
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 8,
                        children: [
                          const Text(
                            'Apodo de la planta',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: AppColors.primaryDark,
                            ),
                          ),
                          TextField(
                            controller: _nicknameController,
                            decoration: InputDecoration(
                              hintText: 'Ej. Señor Helecho',
                              hintStyle: const TextStyle(color: Colors.grey),
                              filled: true,
                              fillColor: AppColors.background,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Species Selection Field (ReadOnly TextField -> CatalogView)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 8,
                        children: [
                          const Text(
                            'Especie',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: AppColors.primaryDark,
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              final selected = await Navigator.push<String>(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const CatalogView(isSelecting: true),
                                ),
                              );
                              if (selected != null) {
                                setState(() {
                                  _selectedSpecies = selected;
                                });
                              }
                            },
                            child: AbsorbPointer(
                              child: TextField(
                                controller: TextEditingController(text: _selectedSpecies),
                                readOnly: true,
                                decoration: InputDecoration(
                                  hintText: 'Seleccionar del catálogo...',
                                  hintStyle: const TextStyle(color: Colors.grey),
                                  suffixIcon: const Icon(
                                    Icons.arrow_forward_ios,
                                    size: 16,
                                    color: AppColors.primaryDark,
                                  ),
                                  filled: true,
                                  fillColor: AppColors.background,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Size Selection Chips
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 8,
                        children: [
                          const Text(
                            'Tamaño actual',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: AppColors.primaryDark,
                            ),
                          ),
                          Row(
                            spacing: 8,
                            children: _sizes.map((size) {
                              final isSelected = size == _selectedSize;

                              return Expanded(
                                child: ChoiceChip(
                                  label: Center(
                                    child: Text(
                                      size,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: isSelected
                                            ? AppColors.onPrimary
                                            : AppColors.primaryDark,
                                      ),
                                    ),
                                  ),
                                  selected: isSelected,
                                  onSelected: (_) {
                                    setState(() {
                                      _selectedSize = size;
                                    });
                                  },
                                  selectedColor: AppColors.primaryDark,
                                  backgroundColor: AppColors.background,
                                  side: BorderSide(
                                    color: isSelected
                                        ? AppColors.primaryDark
                                        : AppColors.primaryLightVariant,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Action button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (dialogContext) {
                        return AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          title: const Row(
                            children: [
                              Text('🪴 ', style: TextStyle(fontSize: 22)),
                              Text(
                                '¡Planta agregada!',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryDark,
                                ),
                              ),
                            ],
                          ),
                          content: const Text(
                            '¿Deseas registrar otra planta que ya tengas en casa?',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.onSurface,
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(dialogContext);
                                setState(() {
                                  _nicknameController.clear();
                                  _selectedSpecies = 'Monstera Deliciosa';
                                  _selectedSize = 'Mediana';
                                });
                              },
                              child: const Text(
                                'Sí, agregar otra',
                                style: TextStyle(
                                  color: AppColors.primaryDark,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(dialogContext);
                                context.push(
                                  AppRoutes.initialSetup,
                                  extra: true,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryDark,
                                foregroundColor: AppColors.onPrimary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: const Text('No, continuar'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: const Text(
                    'Agregar al Jardín',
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