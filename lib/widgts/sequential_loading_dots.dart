import 'package:flutter/material.dart';

class SequentialDotsLoading extends StatelessWidget {
  const SequentialDotsLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F4FA),
      appBar: AppBar(
        title: const Text("Sequential Loading Dots"),
        centerTitle: true,
      ),
      body: const Center(
        child: SequentialLoadingDots(
          color: Colors.blue,
          size: 12,
          duration: Duration(milliseconds: 1500),
        ),
      ),
    );
  }
}

class SequentialLoadingDots extends StatefulWidget {
  final Color color;
  final double size;
  final Duration duration;

  const SequentialLoadingDots({
    super.key,
    this.color = Colors.blue,
    this.size = 12,
    this.duration = const Duration(seconds: 2),
  });

  @override
  State<SequentialLoadingDots> createState() => _SequentialLoadingDotsState();
}

class _SequentialLoadingDotsState extends State<SequentialLoadingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _scaleAnimations;
  late List<Animation<double>> _opacityAnimations;

  final double intervalGap = 0.2;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();

    // Scale animations
    _scaleAnimations = List.generate(3, (index) {
      final start = index * intervalGap;
      final end = start + 0.6;
      return Tween<double>(begin: 0.7, end: 2).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            start,
            end.clamp(0.0, 1.0),
            curve: Curves.elasticOut,
          ), // ← keep elasticOut
        ),
      );
    });

    // Opacity animations
    _opacityAnimations = List.generate(3, (index) {
      final start = index * intervalGap;
      final end = start + 0.6;
      return Tween<double>(begin: 0.3, end: 2).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            start,
            end.clamp(0.0, 1.0),
            curve: Curves.elasticOut,
          ), // ← keep elasticOut
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Determine which dot is "currently active" (growing)
  int get _activeDotIndex {
    final progress = _controller.value;
    for (int i = 3; i >= 0; i--) {
      final start = i * intervalGap;
      final end = start + 0.6;
      if (progress >= start && progress < end) {
        return i;
      }
    }
    return 0;
  }

  Widget _buildDot(int index) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final bool isActive = index == _activeDotIndex;

        return Transform.scale(
          scale: _scaleAnimations[index].value,
          child: Opacity(
            opacity: _opacityAnimations[index].value.clamp(0.0, 1.0),
            child: Container(
              width: widget.size,
              height: widget.size,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                color: isActive
                    ? widget.color.withOpacity(0.4) // active → semi-transparent
                    : widget.color, // inactive → solid
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, _buildDot),
    );
  }
}
