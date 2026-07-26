import 'package:flutter/material.dart';

/// 브랜드 마스코트(저금통 돼지) 자리표시자.
/// 디자인 확정 후 `assets/images/pig.png` 로 교체한다.
class PigMascot extends StatelessWidget {
  const PigMascot({
    super.key,
    this.size = 56,
    this.emoji = '🐷',
    this.background = const Color(0xFFFFE0E6),
  });

  final double size;
  final String emoji;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
      ),
      child: Text(emoji, style: TextStyle(fontSize: size * 0.52)),
    );
  }
}
