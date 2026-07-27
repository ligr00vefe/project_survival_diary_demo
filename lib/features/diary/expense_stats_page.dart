import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/formatters.dart';
import '../../data/mock/mock_diary.dart';
import '../../shared/widgets/app_bottom_nav.dart';
import '../../shared/widgets/app_card.dart';
import 'widgets/category_breakdown_list.dart';
import 'widgets/monthly_compare_chart.dart';
import 'widgets/trend_line_chart.dart';

/// 3번 화면 — 지출 통계.
/// 흐름도 [1. 절약 일기 흐름]의 "카테고리 통계 / 월별 비교" 담당.
class ExpenseStatsPage extends StatefulWidget {
  const ExpenseStatsPage({super.key});

  @override
  State<ExpenseStatsPage> createState() => _ExpenseStatsPageState();
}

class _ExpenseStatsPageState extends State<ExpenseStatsPage> {
  DateTime _month = DateTime(2024, 5);

  void _shiftMonth(int delta) {
    setState(() => _month = DateTime(_month.year, _month.month + delta));
  }

  @override
  Widget build(BuildContext context) {
    final DateTime previousMonth = DateTime(_month.year, _month.month - 1);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(title: const Text('지출 통계')),
      bottomNavigationBar: const AppBottomNav(currentIndex: 1),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: <Widget>[
          _MonthSelector(
            month: _month,
            onPrevious: () => _shiftMonth(-1),
            onNext: () => _shiftMonth(1),
          ),
          const SizedBox(height: 14),
          const _MonthlyTotalCard(),
          const SizedBox(height: 20),
          const CategoryBreakdownList(stats: MockDiary.categoryStats),
          const SizedBox(height: 4),
          AppCard(
            child: MonthlyCompareChart(
              items: MockDiary.monthlyCompare,
              previousLabel: '${previousMonth.month}월',
              currentLabel: '${_month.month}월',
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthSelector extends StatelessWidget {
  const _MonthSelector({
    required this.month,
    required this.onPrevious,
    required this.onNext,
  });

  final DateTime month;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        IconButton(
          onPressed: onPrevious,
          icon: const Icon(Icons.chevron_left, color: AppColors.textTertiary),
        ),
        Row(
          children: <Widget>[
            Text(
              Formatters.yearMonth(month),
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(width: 2),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18,
              color: AppColors.textTertiary,
            ),
          ],
        ),
        IconButton(
          onPressed: onNext,
          icon: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
        ),
      ],
    );
  }
}

class _MonthlyTotalCard extends StatelessWidget {
  const _MonthlyTotalCard();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            flex: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text('이번 달 총 지출', style: AppTextStyles.caption),
                const SizedBox(height: 6),
                Text(
                  Formatters.won(MockDiary.monthlyTotal),
                  style: AppTextStyles.title,
                ),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    const Text('지난 달 대비', style: AppTextStyles.captionTiny),
                    const SizedBox(width: 4),
                    Text(
                      '▲ ${MockDiary.monthlyDiffPercent}%',
                      style: AppTextStyles.captionTiny.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.danger,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Expanded(
            flex: 4,
            child: SizedBox(
              height: 62,
              child: TrendLineChart(values: MockDiary.monthlyTrend),
            ),
          ),
        ],
      ),
    );
  }
}
