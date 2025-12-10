import 'package:flutter/material.dart';

import '../../rolling_hexagon.dart';

class AnimationPage extends StatelessWidget {
  const AnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: ColoredBox(
        color: Color(0xFFE0F0FF),
        child: Center(child: RollingHexagon()),
      ),
    );
  }
}
