import 'dart:math';
import 'package:flutter/material.dart';

class RollingHexagon extends StatefulWidget {
  const RollingHexagon({super.key});

  @override
  State<RollingHexagon> createState() => _RollingHexagonState();
}

class _RollingHexagonState extends State<RollingHexagon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) {
        return Transform.rotate(
          angle: _controller.value * 2 * pi,
          child: child,
        );
      },
      child: Container(
        width: 220,
        height: 220,
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(60),
        ),
        child: const Center(
          child: Text(
            'ROLLING\nNAV BAR',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(offset: Offset(2, 2), blurRadius: 4),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
