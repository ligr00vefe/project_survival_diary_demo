import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models.dart';

/// 지도 목업 캔버스.
///
/// 실제 지도 SDK(Google Maps / 네이버 지도) 연동 전까지 사용하는 자리표시자다.
/// 담당자는 이 위젯만 교체하면 되도록 핀 좌표를 0~1 비율로 관리한다.
class MapCanvas extends StatelessWidget {
  const MapCanvas({
    super.key,
    required this.places,
    required this.selectedId,
    required this.onPlaceTap,
  });

  final List<SavingPlace> places;
  final String? selectedId;
  final ValueChanged<SavingPlace> onPlaceTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final double height = constraints.maxHeight;

        return Stack(
          children: <Widget>[
            Positioned.fill(
              child: CustomPaint(painter: _MapBackgroundPainter()),
            ),
            // 현재 위치
            Positioned(
              left: width * 0.46 - 11,
              top: height * 0.5 - 11,
              child: const _CurrentLocationDot(),
            ),
            ...places.map((SavingPlace place) {
              const double pinWidth = 34;
              const double pinHeight = 42;
              return Positioned(
                left: (width * place.offsetX) - pinWidth / 2,
                top: (height * place.offsetY) - pinHeight,
                child: _MapPin(
                  place: place,
                  selected: place.id == selectedId,
                  onTap: () => onPlaceTap(place),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}

class _MapPin extends StatelessWidget {
  const _MapPin({
    required this.place,
    required this.selected,
    required this.onTap,
  });

  final SavingPlace place;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final double scale = selected ? 1.15 : 1.0;

    return GestureDetector(
      onTap: onTap,
      child: Transform.scale(
        scale: scale,
        alignment: Alignment.bottomCenter,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: place.type.color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2.5),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(place.type.icon, size: 15, color: Colors.white),
            ),
            CustomPaint(
              size: const Size(10, 8),
              painter: _PinTailPainter(color: place.type.color),
            ),
          ],
        ),
      ),
    );
  }
}

class _PinTailPainter extends CustomPainter {
  _PinTailPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Path path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_PinTailPainter oldDelegate) => oldDelegate.color != color;
}

class _CurrentLocationDot extends StatelessWidget {
  const _CurrentLocationDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.info.withValues(alpha: 0.22),
        shape: BoxShape.circle,
      ),
      child: Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          color: AppColors.info,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
        ),
      ),
    );
  }
}

/// 도로/블록 형태만 흉내 낸 지도 배경.
class _MapBackgroundPainter extends CustomPainter {
  static const Color _base = Color(0xFFEFF1EC);
  static const Color _block = Color(0xFFE3E8DF);
  static const Color _road = Color(0xFFFAFAF8);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = _base);

    final Paint blockPaint = Paint()..color = _block;
    const List<List<double>> blocks = <List<double>>[
      <double>[0.05, 0.06, 0.3, 0.18],
      <double>[0.42, 0.05, 0.24, 0.2],
      <double>[0.72, 0.08, 0.24, 0.14],
      <double>[0.06, 0.32, 0.22, 0.22],
      <double>[0.36, 0.3, 0.3, 0.16],
      <double>[0.74, 0.3, 0.2, 0.26],
      <double>[0.08, 0.62, 0.26, 0.2],
      <double>[0.42, 0.56, 0.22, 0.28],
      <double>[0.7, 0.64, 0.26, 0.2],
      <double>[0.2, 0.88, 0.5, 0.1],
    ];

    for (final List<double> b in blocks) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            size.width * b[0],
            size.height * b[1],
            size.width * b[2],
            size.height * b[3],
          ),
          const Radius.circular(6),
        ),
        blockPaint,
      );
    }

    final Paint roadPaint = Paint()
      ..color = _road
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (final double y in <double>[0.28, 0.55, 0.86]) {
      roadPaint.strokeWidth = y == 0.55 ? 12 : 8;
      canvas.drawLine(
        Offset(0, size.height * y),
        Offset(size.width, size.height * y),
        roadPaint,
      );
    }
    for (final double x in <double>[0.32, 0.68]) {
      roadPaint.strokeWidth = 9;
      canvas.drawLine(
        Offset(size.width * x, 0),
        Offset(size.width * x, size.height),
        roadPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_MapBackgroundPainter oldDelegate) => false;
}
