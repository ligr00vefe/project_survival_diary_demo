import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/formatters.dart';
import '../../data/mock/mock_diary.dart';
import '../../data/mock/mock_home.dart';
import '../../data/models.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/empty_state_view.dart';
import '../../shared/widgets/section_header.dart';

/// 홈 > "오늘의 요약 > 더보기" 화면.
/// 오늘 저장된 지출 내역을 나열하고, 항목 삭제(예외 상태) 진입점을 제공한다.
class DailySummaryPage extends StatelessWidget {
  const DailySummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Expense> expenses = MockDiary.todayExpenses;
    final int total =
        expenses.fold<int>(0, (int sum, Expense e) => sum + e.amount);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(title: const Text('오늘의 요약')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: <Widget>[
          AppCard(
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text('오늘 총 지출', style: AppTextStyles.caption),
                      const SizedBox(height: 6),
                      Text(
                        Formatters.won(total),
                        style: AppTextStyles.title,
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    const Text('남은 금액', style: AppTextStyles.caption),
                    const SizedBox(height: 6),
                    Text(
                      Formatters.won(MockHome.budget.remaining),
                      style: AppTextStyles.amount.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SectionHeader(title: '오늘 등록된 지출 ${expenses.length}건'),
          const SizedBox(height: 10),
          if (expenses.isEmpty)
            const EmptyStateView(
              message: '오늘 등록된 지출이 없어요',
              icon: Icons.receipt_long_outlined,
              description: '일기 탭에서 지출을 등록해보세요.',
            )
          else
            ...expenses.map((Expense e) => _ExpenseTile(expense: e)),
        ],
      ),
    );
  }
}

class _ExpenseTile extends StatelessWidget {
  const _ExpenseTile({required this.expense});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: <Widget>[
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: expense.category.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              expense.category.icon,
              size: 18,
              color: expense.category.color,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  expense.title,
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  expense.memo.isEmpty
                      ? expense.category.label
                      : '${expense.category.label} · ${expense.memo}',
                  style: AppTextStyles.captionTiny,
                ),
              ],
            ),
          ),
          Text(
            Formatters.won(expense.amount),
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(width: 4),
          // 흐름도의 "지출 삭제" 예외 상태 진입점. 실제 삭제 로직은 담당자가 연결한다.
          IconButton(
            onPressed: () {},
            visualDensity: VisualDensity.compact,
            icon: const Icon(
              Icons.close_rounded,
              size: 16,
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
