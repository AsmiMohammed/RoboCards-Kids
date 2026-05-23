import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:robocards_kids/core/constants/app_colors.dart';

class FlipFlashCard extends StatefulWidget {
  const FlipFlashCard({
    super.key,
    required this.emoji,
    required this.frontText,
    required this.backText,
    required this.isFlipped,
    required this.onTap,
  });

  final String emoji;
  final String frontText;
  final String backText;
  final bool isFlipped;
  final VoidCallback onTap;

  @override
  State<FlipFlashCard> createState() => _FlipFlashCardState();
}

class _FlipFlashCardState extends State<FlipFlashCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
    value: widget.isFlipped ? 1 : 0,
  );

  @override
  void didUpdateWidget(covariant FlipFlashCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    // The parent controls which side is visible so changing cards resets the flip.
    if (widget.isFlipped != oldWidget.isFlipped) {
      if (widget.isFlipped) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (BuildContext context, _) {
          final double rotation = _controller.value * math.pi;
          final bool showFront = rotation <= math.pi / 2;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(rotation),
            child: showFront
                ? _CardFace(
                    emoji: widget.emoji,
                    title: 'السؤال',
                    content: widget.frontText,
                    hint: 'اضغط باش تشوف الجواب',
                    topColor: AppColors.blueberry,
                    bottomColor: AppColors.sky,
                  )
                : Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(math.pi),
                    child: _CardFace(
                      emoji: '💬',
                      title: 'الجواب',
                      content: widget.backText,
                      hint: 'دابا اختَر: عرفتها أو ما عرفتهاش',
                      topColor: AppColors.coral,
                      bottomColor: AppColors.sunflower,
                    ),
                  ),
          );
        },
      ),
    );
  }
}

class _CardFace extends StatelessWidget {
  const _CardFace({
    required this.emoji,
    required this.title,
    required this.content,
    required this.hint,
    required this.topColor,
    required this.bottomColor,
  });

  final String emoji;
  final String title;
  final String content;
  final String hint;
  final Color topColor;
  final Color bottomColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 520, minHeight: 360),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(34),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[topColor, bottomColor],
        ),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 16,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(emoji, style: const TextStyle(fontSize: 36)),
              const SizedBox(width: 10),
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: Colors.white),
              ),
            ],
          ),
          const Spacer(),
          Center(
            child: Text(
              content,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                height: 1.6,
              ),
            ),
          ),
          const Spacer(),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(
                hint,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
