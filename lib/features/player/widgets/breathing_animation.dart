import 'package:flutter/material.dart';

class BreathingAnimation extends StatefulWidget {
  final Color color;

  const BreathingAnimation({super.key, required this.color});

  @override
  State<BreathingAnimation> createState() => _BreathingAnimationState();
}

class _BreathingAnimationState extends State<BreathingAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _opacityAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _opacityAnim = Tween<double>(begin: 0.15, end: 0.35).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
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
      builder: (_, __) {
        return Stack(
          alignment: Alignment.center,
          children: [
            _buildRing(
              scale: _scaleAnim.value * 1.6,
              opacity: _opacityAnim.value * 0.5,
            ),
            _buildRing(
              scale: _scaleAnim.value * 1.3,
              opacity: _opacityAnim.value * 0.7,
            ),
            _buildRing(
              scale: _scaleAnim.value,
              opacity: _opacityAnim.value,
            ),
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: widget.color.withOpacity(0.9),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.self_improvement_rounded,
                color: Colors.white,
                size: 28,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRing({required double scale, required double opacity}) {
    return Transform.scale(
      scale: scale,
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.color.withOpacity(opacity),
        ),
      ),
    );
  }
}
