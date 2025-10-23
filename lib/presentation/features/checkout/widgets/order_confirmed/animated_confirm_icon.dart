import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constants/app_assets.dart';

class AnimatedConfirmIcon extends StatefulWidget {
  final double size;
  const AnimatedConfirmIcon({super.key, this.size = 160});

  @override
  State<AnimatedConfirmIcon> createState() => _AnimatedConfirmIconState();
}

class _AnimatedConfirmIconState extends State<AnimatedConfirmIcon>
    with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulse;
  late final AnimationController _orbitController;
  late final Animation<double> _orbit;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
      lowerBound: 0.94,
      upperBound: 1.0,
    )..repeat(reverse: true);
    _pulse = CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut);

    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
    _orbit = Tween<double>(
      begin: 0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(parent: _orbitController, curve: Curves.linear));
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _orbitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double size = widget.size;
    return ScaleTransition(
      scale: _pulse,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE3562A), width: 8),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(26),
                child: SvgPicture.asset(
                  AppAssets.orderConfirmIcon,
                  colorFilter: const ColorFilter.mode(
                    Color(0x33E3562A),
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            AnimatedBuilder(
              animation: _orbit,
              builder: (context, child) {
                final double radius = (size / 2) - 28; // inside the ring
                final double dx = radius * math.cos(_orbit.value);
                final double dy = radius * math.sin(_orbit.value);
                return Transform.translate(
                  offset: Offset(dx, dy),
                  child: child,
                );
              },
              child: Container(
                width: 14,
                height: 14,
                decoration: const BoxDecoration(
                  color: Color(0xFFE3562A),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
