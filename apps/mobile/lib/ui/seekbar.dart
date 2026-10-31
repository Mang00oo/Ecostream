import 'dart:math';
import 'package:flutter/material.dart';

class SeekBar extends StatefulWidget {
  final double knobRadius;
  final double knobOffset;
  const SeekBar({
    super.key,
    required this.knobRadius,
    required this.knobOffset,
  });

  @override
  State<SeekBar> createState() => _AudioVisualizerSeekBarState();
}

class _AudioVisualizerSeekBarState extends State<SeekBar> with SingleTickerProviderStateMixin {
  double _progress = 0.35; // Current progress percentage (0.0 to 1.0)

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controller and animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: false);

    _animation = Tween<double>(begin: 360 * (pi/180), end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSeek(Offset localPosition, Size size) {
    setState(() {
      // Calculate where the user touched relative to the widget's full width
      _progress = (localPosition.dx / size.width).clamp(0.0, 1.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, 30.0); // Define height of visualizer

        return GestureDetector(
          // Scrubbing interaction hooks
          onTapDown: (details) => _handleSeek(details.localPosition, size),
          onHorizontalDragUpdate: (details) => _handleSeek(details.localPosition, size),
          child: CustomPaint(
            size: size,
            painter: WaveformPainter(
              progress: _progress,
              activeColor: ColorScheme.of(context).primary,
              inactiveColor: ColorScheme.of(context).onPrimary,
              animation: _animation,
              knobRadius: widget.knobRadius,
              knobOffset: widget.knobOffset,
            ),
          ),
        );
      },
    );
  }
}

class WaveformPainter extends CustomPainter {
  final double progress;
  final Color activeColor;
  final Color inactiveColor;
  final double knobRadius;
  final double knobOffset;
  final Animation<double> animation;

  WaveformPainter({
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
    required this.animation,
    required this.knobRadius,
    required this.knobOffset,
  }) : super(repaint: animation); 

  @override
  void paint(Canvas canvas, Size size) {
    final Paint activePaint = Paint()
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.fill
      ..isAntiAlias = true
      ..color = activeColor;
    final Paint inactivePaint = Paint()
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.fill
      ..isAntiAlias = true
      ..color = inactiveColor;


    final path = Path();

    final double baselineY = size.height -12;

    path.moveTo(0, baselineY);

    for (double x = 0; x <= size.width * progress; x++) {
      // Standard sine wave formula: y = A * sin(B * x + C)
      final double y = baselineY + 
          2 * sin((x * 0.08) + animation.value);
      
      path.lineTo(x, y);
    }
    path.lineTo(size.width * progress, size.height-5); // Bottom-right
    path.lineTo(0, size.height-5);          // Bottom-left
    path.close();

    canvas.drawPath(path, activePaint);

    canvas.drawRRect(RRect.fromLTRBAndCorners(0, size.height, size.width * progress, size.height-10, topLeft: .circular(12), bottomLeft: .circular(12)), activePaint);
    canvas.drawRRect(RRect.fromLTRBAndCorners(size.width * progress, size.height, size.width, size.height-10, topRight: .circular(12), bottomRight: .circular(12)), inactivePaint);
    canvas.drawCircle(Offset(progress * size.width, size.height-knobOffset), knobRadius, activePaint);
  }

  @override
  bool shouldRepaint(covariant WaveformPainter oldDelegate) {
    return oldDelegate.animation.value != animation.value;
  }
}
