import 'package:flutter/material.dart';

class BouncingPlantika extends StatefulWidget {
  final double size;
  const BouncingPlantika({super.key, this.size = 100});

  @override
  State<BouncingPlantika> createState() => _BouncingPlantikaState();
}

class _BouncingPlantikaState extends State<BouncingPlantika>
    with SingleTickerProviderStateMixin {
  late final AnimationController _jumpController;

  @override
  void initState() {
    super.initState();
    _jumpController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _jumpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _jumpController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -10.0 * Curves.easeInOutSine.transform(_jumpController.value)),
          child: child,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(widget.size / 2),
          child: Image.asset(
            'assets/icons/icon.png',
            width: widget.size,
            height: widget.size,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
