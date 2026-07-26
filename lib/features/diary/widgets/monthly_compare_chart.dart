import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models.dart';

/// 카테고리별 전월/당월 지출을 나란히 비교하는 막대 차트.
class MonthlyCompareChart extends StatelessWidget {
  const MonthlyCompareChart({
    super.key,
    required this.items,
    required this.previousLabel,
    required this.currentLabel,
  });

  final List<MonthlyCompare> items;
  final String previousLabel;
  final String currentLabel;

  static const double _chartHeight = 150;
  static const int _maxValue = 80000;
  static const List<int> _gridValues = <int>[80000, 60000, 40000, 20000, 0];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            const Text('월별 비교', style: AppTextStyles.sectionTitle),
            const Spacer(),
            _LegendDot(
              color: AppColors.primarySoft,
              label: previousLabel,
              borderColor: AppColors.primary,
            ),
            const SizedBox(width: 10),
            _LegendDot(color: AppColors.primary, label: currentLabel),
            const SizedBox(width: 10),
            const Text('(단위: 원)', style: AppTextStyles.captionTiny),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: _chartHeight + 22,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const _YAxisLabels(values: _gridValues, height: _chartHeight),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  children: <Widget>[
                    SizedBox(
                      height: _chartHeight,
                      child: Stack(
                        children: <Widget>[
                          _GridLines(count: _gridValues.length),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: items.map((MonthlyCompare item) {
                              return Expanded(
                                child: _BarGroup(
                                  item: item,
                                  maxValue: _maxValue,
                                  chartHeight: _chartHeight,
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: items.map((MonthlyCompare item) {
                        return Expanded(
                          child: Text(
                            item.category.label,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.captionTiny,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BarGroup extends StatelessWidget {
  const _BarGroup({
    required this.item,
    required this.maxValue,
    required this.chartHeight,
  });

  final MonthlyCompare item;
  final int maxValue;
  final double chartHeight;

  double _heightFor(int value) =>
      (value / maxValue).clamp(0.0, 1.0) * chartHeight;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        _Bar(
          height: _heightFor(item.previous),
          color: AppColors.primarySoft,
          borderColor: AppColors.primary.withValues(alpha: 0.35),
        ),
        const SizedBox(width: 4),
        _Bar(height: _heightFor(item.current), color: AppColors.primary),
      ],
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.height, required this.color, this.borderColor});

  final double height;
  final Color color;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 11,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
        border: borderColor == null ? null : Border.all(color: borderColor!),
      ),
    );
  }
}

class _GridLines extends StatelessWidget {
  const _GridLines({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List<Widget>.generate(
        count,
        (_) => Container(height: 1, color: AppColors.divider),
      ),
    );
  }
}

class _YAxisLabels extends StatelessWidget {
  const _YAxisLabels({required this.values, required this.height});

  final List<int> values;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 30,
      height: height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: values.map((int value) {
          return Transform.translate(
            offset: const Offset(0, -5),
            child: Text(
              value == 0 ? '0' : '${value ~/ 1000}K',
              style: AppTextStyles.captionTiny,
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({
    required this.color,
    required this.label,
    this.borderColor,
  });

  final Color color;
  final String label;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
            border: borderColor == null ? null : Border.all(color: borderColor!),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: AppTextStyles.captionTiny),
      ],
    );
  }
}
