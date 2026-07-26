import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models.dart';

/// "오늘의 요약" 4칸 지표 (지출 / 절약 / 카테고리 1위 / 잔여 예산).
class TodaySummaryGrid extends StatelessWidget {
  const TodaySummaryGrid({super.key, required this.budget});

  final BudgetSummary budget;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          child: _SummaryTile(
            label: '지출',
            value: Formatters.won(budget.todaySpent),
            delta: '▲ ${Formatters.number(budget.todaySpentDiff)}원',
            deltaColor: AppColors.danger,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _SummaryTile(
            label: '절약',
            value: Formatters.won(budget.todaySaved),
            delta: '▲ ${Formatters.number(budget.todaySavedDiff)}원',
            deltaColor: AppColors.primary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _SummaryTile(
            label: '카테고리 1위',
            value: budget.topCategory.label,
            valueIcon: budget.topCategory.icon,
            valueIconColor: budget.topCategory.color,
            delta: Formatters.won(budget.topCategoryAmount),
            deltaColor: AppColors.textSecondary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _SummaryTile(
            label: '잔여 예산',
            value: Formatters.won(budget.remaining),
            delta: '한도 ${Formatters.number(budget.dailyLimit)}원',
            deltaColor: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.label,
    required this.value,
    required this.delta,
    required this.deltaColor,
    this.valueIcon,
    this.valueIconColor,
  });

  final String label;
  final String value;
  final String delta;
  final Color deltaColor;
  final IconData? valueIcon;
  final Color? valueIconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.captionTiny,
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: AppTextStyles.body.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              if (valueIcon != null) ...<Widget>[
                const SizedBox(width: 3),
                Icon(valueIcon, size: 13, color: valueIconColor),
              ],
            ],
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              delta,
              style: AppTextStyles.captionTiny.copyWith(
                fontWeight: FontWeight.w700,
                color: deltaColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
