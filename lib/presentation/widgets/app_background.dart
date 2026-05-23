import 'package:flutter/material.dart';
import 'package:robocards_kids/core/constants/app_colors.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            Color(0xFFB4E8FF),
            Color(0xFFFFF3C8),
            Color(0xFFFFE2D6),
          ],
        ),
      ),
      child: Stack(
        children: <Widget>[
          const Positioned(
            top: -40,
            right: -20,
            child: _Bubble(size: 140, color: AppColors.blush),
          ),
          const Positioned(
            top: 60,
            left: -30,
            child: _Bubble(size: 110, color: AppColors.paleBlue),
          ),
          const Positioned(
            bottom: 140,
            right: -10,
            child: _Bubble(size: 120, color: AppColors.paleYellow),
          ),
          const Positioned(
            bottom: -10,
            left: 20,
            child: _Bubble(size: 160, color: AppColors.paleMint),
          ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.65),
        ),
      ),
    );
  }
}
