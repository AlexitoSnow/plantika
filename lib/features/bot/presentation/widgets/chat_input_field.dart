import 'package:flutter/material.dart';
import 'package:plantika/core/themes/app_theme.dart';

class ChatInputField extends StatefulWidget {
  const ChatInputField({
    required this.onSend,
    this.plants = const [],
    this.selectedPlantName,
    this.onPlantChanged,
    super.key,
  });

  final ValueChanged<String> onSend;
  final List<String> plants;
  final String? selectedPlantName;
  final ValueChanged<String>? onPlantChanged;

  @override
  State<ChatInputField> createState() => _ChatInputFieldState();
}

class _ChatInputFieldState extends State<ChatInputField> {
  final _controller = TextEditingController();

  void _handleSubmitted() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      widget.onSend(text);
      _controller.clear();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentPlant = widget.plants.contains(widget.selectedPlantName)
        ? widget.selectedPlantName
        : (widget.plants.isNotEmpty ? widget.plants.first : 'General');

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        spacing: 8,
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              onSubmitted: (_) => _handleSubmitted(),
              decoration: InputDecoration(
                hintText: 'Pregúntame...',
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                filled: true,
                fillColor: AppColors.surface,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: currentPlant,
                        isDense: true,
                        icon: const Icon(
                          Icons.keyboard_arrow_down,
                          color: AppColors.primaryDark,
                          size: 18,
                        ),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: AppColors.primaryDark,
                        ),
                        items: widget.plants.isEmpty
                            ? [
                                const DropdownMenuItem(
                                  value: 'General',
                                  child: Text('General'),
                                ),
                              ]
                            : widget.plants.map((p) {
                                return DropdownMenuItem<String>(
                                  value: p,
                                  child: Text(p),
                                );
                              }).toList(),
                        onChanged: (val) {
                          if (val != null && widget.onPlantChanged != null) {
                            widget.onPlantChanged!(val);
                          }
                        },
                      ),
                    ),
                  ),
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 0,
                  minHeight: 0,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Material(
            color: AppColors.primaryDark,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: _handleSubmitted,
              child: const Padding(
                padding: EdgeInsets.all(12),
                child: Icon(
                  Icons.arrow_forward,
                  color: AppColors.onPrimary,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
