import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'arc_theme.dart';

class ReactorDisplay extends StatefulWidget {
  const ReactorDisplay({
    super.key,
    this.size = 176,
    this.energy = 1,
    this.ringsProgress = 1,
    this.animate = true,
  });

  final double size;
  final double energy;
  final double ringsProgress;
  final bool animate;

  @override
  State<ReactorDisplay> createState() => _ReactorDisplayState();
}

class _ReactorDisplayState extends State<ReactorDisplay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  );

  @override
  void initState() {
    super.initState();
    if (widget.animate) _spin.repeat();
  }

  @override
  void didUpdateWidget(covariant ReactorDisplay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animate != widget.animate) {
      widget.animate ? _spin.repeat() : _spin.stop();
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: widget.size,
      child: AnimatedBuilder(
        animation: _spin,
        builder: (context, _) {
          return CustomPaint(
            painter: _ReactorPainter(
              rotation: _spin.value * math.pi * 2,
              energy: widget.energy,
              ringsProgress: widget.ringsProgress,
            ),
          );
        },
      ),
    );
  }
}

class _ReactorPainter extends CustomPainter {
  const _ReactorPainter({
    required this.rotation,
    required this.energy,
    required this.ringsProgress,
  });

  final double rotation;
  final double energy;
  final double ringsProgress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide * 0.43;

    canvas.drawCircle(
      center,
      radius * 1.2,
      Paint()
        ..color = ArcColors.blue.withValues(alpha: 0.10 * energy)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.30),
    );

    for (var ring = 0; ring < 3; ring++) {
      final r = radius * (0.57 + ring * 0.19);
      canvas.drawCircle(
        center,
        r * (0.72 + ringsProgress * 0.28),
        Paint()
          ..color = (ring == 1 ? ArcColors.cyan : ArcColors.blue)
              .withValues(
                alpha: ringsProgress * (0.30 + energy * 0.47) / (ring + 1),
              )
          ..style = PaintingStyle.stroke
          ..strokeWidth = ring == 1 ? 2 : 1,
      );
    }

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);
    final arcPaint = Paint()
      ..color = ArcColors.cyan.withValues(alpha: 0.9 * energy * ringsProgress)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 4; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: Offset.zero, radius: radius * 0.84),
        i * math.pi / 2 + 0.16,
        math.pi / 3,
        false,
        arcPaint,
      );
    }
    canvas.restore();

    canvas.drawCircle(
      center,
      radius * 0.43,
      Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withValues(alpha: 0.2 + energy * 0.8),
            ArcColors.cyan.withValues(alpha: 0.2 + energy * 0.8),
            ArcColors.blue.withValues(alpha: (0.2 + energy * 0.8) * 0.85),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: radius * 0.43)),
    );
    canvas.drawCircle(
      center,
      radius * 0.49,
      Paint()
        ..color = ArcColors.cyan.withValues(alpha: (0.2 + energy * 0.8) * 0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(covariant _ReactorPainter oldDelegate) =>
      oldDelegate.rotation != rotation ||
      oldDelegate.energy != energy ||
      oldDelegate.ringsProgress != ringsProgress;
}
