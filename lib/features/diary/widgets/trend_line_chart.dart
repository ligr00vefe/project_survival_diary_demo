import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// 이번 달 지출 추이를 보여주는 미니 라인 차트.
/// 외부 차트 패키지 없이 CustomPainter로 그린다.
class TrendLineChart extends StatelessWidget {
  const TrendLineChart({
    super.key,
    required this.values,
    this.color = AppColors.primary,
  });

  final List<double> values;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _TrendLinePainter(values: values, color: color),
      child: const SizedBox.expand(),
    );
  }
}

class _TrendLinePainter extends CustomPainter {
  _TrendLinePainter({required this.values, required this.color});

  final List<double> values;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    final double maxValue = values.reduce((double a, double b) => a > b ? a : b);
    final double minValue = values.reduce((double a, double b) => a < b ? a : b);
    final double range = (maxValue - minValue).abs() < 0.001
        ? 1
        : maxValue - minValue;

    final List<Offset> points = <Offset>[
      for (int i = 0; i < values.length; i++)
        Offset(
          size.width * i / (values.length - 1),
          size.height - ((values[i] - minValue) / range) * size.height,
        ),
    ];

    final Path line = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      final Offset previous = points[i - 1];
      final Offset current = points[i];
      final double midX = (previous.dx + current.dx) / 2;
      line.cubicTo(midX, previous.dy, midX, current.dy, current.dx, current.dy);
    }

    final Path fill = Path.from(line)
      ..lineTo(points.last.dx, size.height)
      ..lineTo(points.first.dx, size.height)
      ..close();

    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            color.withValues(alpha: 0.22),
            color.withValues(alpha: 0.0),
          ],
        ).createShader(Offset.zero & size),
    );

    canvas.drawPath(
      line,
      Paint()
        ..color = color
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawCircle(points.last, 3.5, Paint()..color = color);
    canvas.drawCircle(
      points.last,
      1.6,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(_TrendLinePainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.color != color;
}
