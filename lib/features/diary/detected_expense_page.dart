import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock/mock_diary.dart';
import '../../data/models.dart';
import '../../shared/widgets/empty_state_view.dart';
import 'widgets/detected_expense_card.dart';

/// 지출 등록 > "더보기" — 감지된 결제 알림 전체 목록.
class DetectedExpensePage extends StatelessWidget {
  const DetectedExpensePage({super.key});

  @override
  Widget build(BuildContext context) {
    const List<DetectedExpense> items = MockDiary.detectedExpenses;

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(title: const Text('감지된 결제 내역')),
      body: items.isEmpty
          ? const EmptyStateView(
              message: '감지된 결제 알림이 없어요',
              icon: Icons.notifications_none_rounded,
              description: '알림 접근 권한을 허용하면 자동으로 찾아드려요.',
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
              children: <Widget>[
                Text(
                  '총 ${items.length}건의 결제를 감지했어요',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 12),
                ...items.map(
                  (DetectedExpense item) => DetectedExpenseCard(
                    item: item,
                    showSource: true,
                    onAdd: () {},
                  ),
                ),
              ],
            ),
    );
  }
}
