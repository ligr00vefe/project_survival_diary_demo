import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock/mock_home.dart';
import '../../data/models.dart';
import '../../shared/widgets/section_header.dart';
import 'widgets/budget_hero_card.dart';
import 'widgets/limit_warning_banner.dart';
import 'widgets/saving_tip_card.dart';
import 'widgets/today_summary_grid.dart';

/// 1번 화면 — 홈 대시보드.
/// 흐름도 [1. 절약 일기 흐름]의 시작점.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const BudgetSummary budget = MockHome.budget;

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        centerTitle: false,
        titleSpacing: 20,
        title: const Text(
          '안녕하세요, ${MockHome.userName}님! 👋',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: <Widget>[
          _NotificationButton(
            unreadCount: MockHome.notifications
                .where((AppNotification n) => n.isUnread)
                .length,
            onTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.notification),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            BudgetHeroCard(
              budget: budget,
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.budgetSetting),
            ),
            const SizedBox(height: 14),
            if (budget.isNearLimit)
              LimitWarningBanner(
                level: budget.isOverLimit
                    ? LimitWarningLevel.over
                    : LimitWarningLevel.near,
              ),
            const SizedBox(height: 20),
            SectionHeader(
              title: '오늘의 요약',
              actionLabel: '더보기',
              onActionTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.dailySummary),
            ),
            const SizedBox(height: 10),
            const SizedBox(
              height: 92,
              child: TodaySummaryGrid(budget: budget),
            ),
            const SizedBox(height: 18),
            const SavingTipCard(
              title: MockHome.savingTipTitle,
              body: MockHome.savingTipBody,
            ),
            const SizedBox(height: 18),
            _QuickActionRow(
              onAddExpense: () =>
                  Navigator.of(context).pushNamed(AppRoutes.detectedExpenses),
              onOpenStats: () =>
                  Navigator.of(context).pushNamed(AppRoutes.expenseStats),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton({required this.unreadCount, required this.onTap});

  final int unreadCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            const Icon(Icons.notifications_none_rounded, size: 24),
            if (unreadCount > 0)
              Positioned(
                right: -1,
                top: -1,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.danger,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// 홈에서 바로 진입 가능한 보조 동선.
class _QuickActionRow extends StatelessWidget {
  const _QuickActionRow({
    required this.onAddExpense,
    required this.onOpenStats,
  });

  final VoidCallback onAddExpense;
  final VoidCallback onOpenStats;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: _QuickActionTile(
            icon: Icons.add_card_outlined,
            label: '감지된 결제 확인',
            onTap: onAddExpense,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _QuickActionTile(
            icon: Icons.bar_chart_rounded,
            label: '지출 통계 보기',
            onTap: onOpenStats,
          ),
        ),
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: <Widget>[
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.caption.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
