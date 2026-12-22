import 'package:flutter/material.dart';

/// The heartbeat trace from the logo, drawn as one thin line.
class PulseLine extends StatelessWidget {
  final Color color;
  const PulseLine({super.key, required this.color});

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _PulsePainter(color), size: Size.infinite);
}

class _PulsePainter extends CustomPainter {
  final Color color;
  const _PulsePainter(this.color);

  static const List<Offset> _beat = [
    Offset(0, 0.60),
    Offset(0.30, 0.60),
    Offset(0.35, 0.48),
    Offset(0.40, 0.60),
    Offset(0.45, 0.60),
    Offset(0.50, 0.08),
    Offset(0.56, 0.95),
    Offset(0.61, 0.60),
    Offset(0.68, 0.60),
    Offset(0.73, 0.42),
    Offset(0.79, 0.60),
    Offset(1, 0.60),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final path =
        Path()..addPolygon([
          for (final point in _beat)
            Offset(point.dx * size.width, point.dy * size.height),
        ], false);
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_PulsePainter oldDelegate) => oldDelegate.color != color;
}
