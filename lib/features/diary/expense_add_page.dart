import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock/mock_diary.dart';
import '../../data/models.dart';
import '../root/root_shell.dart';
import 'widgets/detected_expense_card.dart';
import 'widgets/expense_input_form.dart';

/// 2번 화면 — 지출 등록 (하단 네비 "일기" 탭).
/// 흐름도 [1. 절약 일기 흐름]의 "지출 발생 또는 직접 입력" 단계.
class ExpenseAddPage extends StatefulWidget {
  const ExpenseAddPage({super.key});

  @override
  State<ExpenseAddPage> createState() => _ExpenseAddPageState();
}

class _ExpenseAddPageState extends State<ExpenseAddPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController =
      TabController(length: 2, vsync: this);

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => RootShell.goToTab(context, 0),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        ),
        title: const Text('지출 등록'),
        actions: <Widget>[
          IconButton(
            tooltip: '지출 통계',
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.expenseStats),
            icon: const Icon(Icons.bar_chart_rounded),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(46),
          child: Container(
            color: AppColors.surface,
            child: TabBar(
              controller: _tabController,
              indicatorColor: AppColors.primary,
              indicatorWeight: 2.5,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textTertiary,
              labelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              tabs: const <Widget>[
                Tab(text: '자동 등록'),
                Tab(text: '직접 입력'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const <Widget>[
          _AutoRegisterTab(),
          _ManualRegisterTab(),
        ],
      ),
    );
  }
}

/// 자동 등록 탭 — 알림에서 감지된 결제 내역 + 직접 입력 폼.
class _AutoRegisterTab extends StatelessWidget {
  const _AutoRegisterTab();

  @override
  Widget build(BuildContext context) {
    const List<DetectedExpense> detected = MockDiary.detectedExpenses;
    final DetectedExpense first = detected.first;
    final int restCount = detected.length - 1;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Row(
            children: <Widget>[
              Text('알림에서 감지된 내역', style: AppTextStyles.sectionTitle),
              SizedBox(width: 6),
              Tooltip(
                message: '결제 알림을 읽어 지출을 자동으로 찾아드려요.',
                child: Icon(
                  Icons.info_outline,
                  size: 15,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          DetectedExpenseCard(item: first, onAdd: () {}),
          const SizedBox(height: 4),
          InkWell(
            onTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.detectedExpenses),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: <Widget>[
                  const Expanded(
                    child: Text(
                      '카드/간편결제 알림을 감지했어요!',
                      style: AppTextStyles.caption,
                    ),
                  ),
                  Text(
                    '더보기 ($restCount)',
                    style: AppTextStyles.caption.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: AppColors.textTertiary,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          const ExpenseInputForm(),
        ],
      ),
    );
  }
}

/// 직접 입력 탭 — 폼만 노출.
class _ManualRegisterTab extends StatelessWidget {
  const _ManualRegisterTab();

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 20, 16, 32),
      child: ExpenseInputForm(showSectionTitle: false),
    );
  }
}
